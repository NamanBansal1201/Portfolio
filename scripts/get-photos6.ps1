# v6 photo fetcher: burst.shopify.com search (query-relevant slugs), keyword filter, sheets
$ErrorActionPreference = 'Stop'
$root = 'C:\Users\Acer\Documents\Default Project\img-candidates'
$hw = @{ 'User-Agent' = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36' }
Add-Type -AssemblyName System.Drawing

$targets = @(
  @{ s='a'; n='hero';      q='bakery';            k=@('bread','pastr','croissant','bakery','cake','coffee','bake') },
  @{ s='a'; n='interior';  q='cafe interior';     k=@('cafe','coffee-shop','restaurant','interior','cafe-') },
  @{ s='a'; n='owner';     q='baker';             k=@('baker','chef','apron','baking','cook') },
  @{ s='a'; n='croissant'; q='croissant';         k=@('croissant','pastr','bread') },
  @{ s='a'; n='sourdough'; q='sourdough bread';   k=@('bread','sourdough','loaf') },
  @{ s='a'; n='special';   q='cake';              k=@('cake','dessert','slice') },
  @{ s='b'; n='hero';      q='hair salon';        k=@('salon','hairdress','barber','hairstyl','hair-') },
  @{ s='b'; n='stylist1';  q='hairstylist';       k=@('hairdress','hairstyl','stylist','salon') },
  @{ s='b'; n='stylist2';  q='barber';            k=@('barber','hairdress','haircut') },
  @{ s='b'; n='stylist3';  q='woman portrait';    k=@('woman','portrait','smiling','lady') },
  @{ s='b'; n='g1';        q='long hair';         k=@('long-hair','wavy','hair') },
  @{ s='b'; n='g2';        q='short hair';        k=@('short-hair','bob','haircut') },
  @{ s='b'; n='g3';        q='curly hair';        k=@('curly','curl','hair') },
  @{ s='b'; n='g4';        q='blonde hair';       k=@('blond','hair') },
  @{ s='b'; n='g5';        q='hair coloring';     k=@('color','dye','hair') },
  @{ s='b'; n='g6';        q='braids';            k=@('braid','locs','twist','hair') }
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
  $got = 0
  $slugs = @()
  try {
    $page = Invoke-WebRequest ('https://burst.shopify.com/photos/search?q=' + [uri]::EscapeDataString($t.q)) -Headers $hw -UseBasicParsing -TimeoutSec 30
    $m = [regex]::Matches($page.Content, 'burst\.shopifycdn\.com/photos/([a-z0-9\-]+)\.jpg')
    foreach ($x in $m) {
      $slug = $x.Groups[1].Value
      if ($t.k.Count -gt 0 -and -not ($t.k | Where-Object { $slug -like "*$_*" })) { continue }
      if ($slugs -notcontains $slug) { $slugs += $slug }
    }
  } catch { Write-Output ("search failed " + $t.n + ": " + $_.Exception.Message) }
  foreach ($slug in $slugs) {
    if ($got -ge 3) { break }
    $u = "https://burst.shopifycdn.com/photos/$slug.jpg?width=1600&format=pjpg&exif=0&iptc=0"
    if (Save-Jpg $u "$dir\$($t.n)-b$got.jpg") {
      $credits += [pscustomobject]@{ site=$t.s; file="$($t.n)-b$got.jpg"; slug=$slug; src=$u; lic='Burst free license (Shopify)' }
      $got++
    }
  }
  Write-Output ("{0}/{1}: {2} burst candidates ({3} slugs)" -f $t.s, $t.n, $got, $slugs.Count)
}
if ($credits.Count -gt 0) { $credits | ConvertTo-Json | Set-Content (Join-Path $root 'credits-burst.json') }

function New-Sheet($site) {
  $dir = Join-Path $root $site
  $files = @(Get-ChildItem "$dir\*.jpg" -ErrorAction SilentlyContinue | Sort-Object Name)
  if ($files.Count -eq 0) { return }
  $cellW = 340; $cellH = 340; $labelH = 24; $cols = 4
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
