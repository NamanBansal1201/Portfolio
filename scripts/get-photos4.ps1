# v4 photo fetcher: nappy.co search (alt-text filtered) with commons fallback, credits, sheets
$ErrorActionPreference = 'Stop'
$root = 'C:\Users\Acer\Documents\Default Project\img-candidates'
$hw = @{ 'User-Agent' = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36' }
$cu = @{ 'User-Agent' = 'NamanDemoSites/1.0 (demo project; demo@example.com)' }
Add-Type -AssemblyName System.Drawing

# keywords: alt text must contain at least one (unless none given)
$targets = @(
  @{ s='a'; n='hero';      q='bakery pastry';   k=@('bakery','bread','pastr','croissant','cake') },
  @{ s='a'; n='interior';  q='cafe interior';   k=@('cafe','coffee shop','restaurant','interior','table') },
  @{ s='a'; n='owner';     q='baker woman';     k=@('baker','chef','cook','bakery','woman') },
  @{ s='a'; n='special';   q='coffee cake';     k=@('cake','coffee','dessert','pastr') },
  @{ s='b'; n='hero';      q='hair salon';      k=@('salon','barber','hair','stylist') },
  @{ s='b'; n='stylist1';  q='hairstylist';     k=@('hair','stylist','salon','barber') },
  @{ s='b'; n='stylist2';  q='barber';          k=@('barber','hair','salon') },
  @{ s='b'; n='stylist3';  q='woman portrait';  k=@('woman','portrait','smiling','hair') },
  @{ s='b'; n='g1';        q='long hair';       k=@('hair','long') },
  @{ s='b'; n='g2';        q='short hair';      k=@('hair','short','bob') },
  @{ s='b'; n='g3';        q='curly hair';      k=@('curly','hair','curls') },
  @{ s='b'; n='g4';        q='blonde hair';     k=@('blond','hair','braids') },
  @{ s='b'; n='g5';        q='black woman hair';k=@('hair','woman','portrait') },
  @{ s='b'; n='g6';        q='hair braids';     k=@('braid','hair','locs','twist') }
)

function Save-Jpg($url, $dest) {
  $tmp = "$dest.raw"
  try {
    Invoke-WebRequest -Uri $url -OutFile $tmp -Headers $hw -TimeoutSec 60 -UseBasicParsing
    if ((Get-Item $tmp).Length -lt 45000) { Remove-Item $tmp -Force; return $false }
    $img = [System.Drawing.Image]::FromFile($tmp)
    if ($img.Width -lt 800) { $img.Dispose(); Remove-Item $tmp -Force; return $false }
    $img.Save($dest, [System.Drawing.Imaging.ImageFormat]::Jpeg)
    $img.Dispose(); Remove-Item $tmp -Force
    return $true
  } catch { Remove-Item $tmp -Force -ErrorAction SilentlyContinue; return $false }
}

$credits = @()
foreach ($t in $targets) {
  $dir = Join-Path $root $t.s
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  $got = @(Get-ChildItem "$dir\$($t.n)-*.jpg" -ErrorAction SilentlyContinue).Count
  $urls = @()
  try {
    $page = Invoke-WebRequest ('https://nappy.co/search?q=' + [uri]::EscapeDataString($t.q)) -Headers $hw -UseBasicParsing -TimeoutSec 30
    $pairs = [regex]::Matches($page.Content, '<img[^>]+src="(https://images\.nappy\.co/photo/[^"]+\.jpg[^"]*)"[^>]*?(?:alt="([^"]*)")?')
    foreach ($p in $pairs) {
      $u = $p.Groups[1].Value
      $alt = if ($p.Groups[2].Success) { $p.Groups[2].Value.ToLower() } else { '' }
      if ($t.k.Count -gt 0 -and $alt -and -not ($t.k | Where-Object { $alt -like "*$_*" })) { continue }
      if ($urls -notcontains $u) { $urls += $u }
    }
  } catch { Write-Output ("search failed for " + $t.n + ": " + $_.Exception.Message) }
  foreach ($u in $urls) {
    if ($got -ge 3) { break }
    if (Save-Jpg $u "$dir\$($t.n)-$got.jpg") {
      $credits += [pscustomobject]@{ site=$t.s; file="$($t.n)-$got.jpg"; src=$u; lic='Nappy license (free, no attribution required)' }
      $got++
    }
  }
  Write-Output ("{0}/{1}: {2} candidates ({3} urls)" -f $t.s, $t.n, $got, $urls.Count)
}
if ($credits.Count -gt 0) { $credits | ConvertTo-Json | Set-Content (Join-Path $root 'credits-nappy.json') }

function New-Sheet($site) {
  $dir = Join-Path $root $site
  $files = @(Get-ChildItem "$dir\*.jpg" -ErrorAction SilentlyContinue | Sort-Object Name)
  if ($files.Count -eq 0) { return }
  $cellW = 380; $cellH = 380; $labelH = 26; $cols = 3
  $rows = [math]::Ceiling($files.Count / $cols)
  $bmp = New-Object System.Drawing.Bitmap(($cellW * $cols), ($rows * ($cellH + $labelH)))
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.Clear([System.Drawing.Color]::FromArgb(255, 245, 245, 245))
  $font = New-Object System.Drawing.Font('Consolas', 13, [System.Drawing.FontStyle]::Bold)
  $fmt = [System.Drawing.StringFormat]::GenericTypographic
  for ($i = 0; $i -lt $files.Count; $i++) {
    $col = $i % $cols; $row = [math]::Floor($i / $cols)
    $x = $col * $cellW; $y = $row * ($cellH + $labelH)
    $g.DrawString($files[$i].BaseName, $font, [System.Drawing.Brushes]::Black, ($x + 4), ($y + 4), $fmt)
    try {
      $img = [System.Drawing.Image]::FromFile($files[$i].FullName)
      $scale = [math]::Min($cellW / $img.Width, $cellH / $img.Height)
      $w = [int]($img.Width * $scale); $h = [int]($img.Height * $scale)
      $g.DrawImage($img, ($x + [int](($cellW - $w) / 2)), ($y + $labelH + [int](($cellH - $h) / 2)), $w, $h)
      $img.Dispose()
    } catch { }
  }
  $g.Dispose()
  $bmp.Save((Join-Path $root "sheet-$site.png"), [System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()
  Write-Output "sheet: sheet-$site.png"
}
New-Sheet 'a'
New-Sheet 'b'
Write-Output 'DONE'
