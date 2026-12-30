# v3 photo fetcher: Commons list=categorymembers + search retry, license ranking, credits, sheets
$ErrorActionPreference = 'Stop'
$root = 'C:\Users\Acer\Documents\Default Project\img-candidates'
$ua = @{ 'User-Agent' = 'NamanDemoSites/1.0 (demo project; demo@example.com)' }
Add-Type -AssemblyName System.Drawing

$targets = @(
  @{ s='a'; n='hero';      c=@('Croissants','Bakery products','Bread') },
  @{ s='a'; n='interior';  c=@('Interiors of cafés','Coffeehouses','Cafés') },
  @{ s='a'; n='owner';     c=@('Bakers','Women bakers','Bakeries') },
  @{ s='a'; n='special';   c=@('Cake slices','Coffee and cake','Sponge cakes') },
  @{ s='b'; n='hero';      c=@('Hair salons','Barbershops','Hairdressers') },
  @{ s='b'; n='stylist1';  c=@('Female hairdressers','Hairdressers') },
  @{ s='b'; n='stylist2';  c=@('Male barbers','Barbers','Barbers at work') },
  @{ s='b'; n='stylist3';  c=@('Female hairdressers','Hairdressers','Hairstylists') },
  @{ s='b'; n='g1';        c=@('Long hair','Wavy hair','Blond hair') },
  @{ s='b'; n='g2';        c=@('Bob haircut','Hairstyles','Hairdressing') },
  @{ s='b'; n='g3';        c=@('Red hair','Red-haired women','Gingers') },
  @{ s='b'; n='g4';        c=@('Curly hair','Curly-haired women','Afro-textured hair') },
  @{ s='b'; n='g5';        c=@('Blond hair','Blondes','Highlighted hair') },
  @{ s='b'; n='g6';        c=@('Updos','Hairstyles','Buns (hairstyle)') }
)

function LicRank($lic) {
  if ($lic -match 'CC0|Public domain') { return 0 }
  if ($lic -match '^CC BY 4|^CC BY 3|^CC BY 2|^CC BY 1') { return 1 }
  return -1   # skip BY-SA and others to keep licensing simple
}

function Get-CatTitles($cats) {
  $out = @()
  foreach ($c in $cats) {
    try {
      $u = 'https://commons.wikimedia.org/w/api.php?action=query&list=categorymembers&cmtitle=' + [uri]::EscapeDataString("Category:$c") + '&cmtype=file&cmlimit=50&format=json'
      $r = Invoke-RestMethod $u -Headers $ua -TimeoutSec 30
      $out += @($r.query.categorymembers | ForEach-Object { $_.title } | Where-Object { $_ -match '\.(jpg|jpeg)$' })
    } catch { }
    if ($out.Count -ge 18) { break }
  }
  return $out
}

function Get-SearchTitles($q) {
  for ($i = 0; $i -lt 3; $i++) {
    try {
      $u = 'https://commons.wikimedia.org/w/api.php?action=query&generator=search&gsrsearch=' + [uri]::EscapeDataString("filetype:bitmap $q") + '&gsrnamespace=6&gsrlimit=14&format=json'
      $r = Invoke-RestMethod $u -Headers $ua -TimeoutSec 30
      if ($r.query.pages) { return @($r.query.pages | ForEach-Object { $_.title }) }
    } catch { }
    Start-Sleep -Seconds 5
  }
  return @()
}

function Get-Infos($titles) {
  $out = @()
  for ($i = 0; $i -lt $titles.Count; $i += 25) {
    $end = [math]::Min($i + 24, $titles.Count - 1)
    $batch = @($titles[$i..$end])
    $u = 'https://commons.wikimedia.org/w/api.php?action=query&titles=' + [uri]::EscapeDataString(($batch -join '|')) + '&prop=imageinfo&iiprop=url|mime|extmetadata&iiurlwidth=1600&format=json'
    try { $r = Invoke-RestMethod $u -Headers $ua -TimeoutSec 30 } catch { continue }
    foreach ($p in $r.query.pages.PSObject.Properties.Value) {
      if (-not $p.imageinfo) { continue }
      $ii = $p.imageinfo[0]
      if ($ii.mime -ne 'image/jpeg') { continue }
      $lic = [string]$ii.extmetadata.LicenseShortName.value
      $rank = LicRank $lic
      if ($rank -lt 0) { continue }
      $out += [pscustomobject]@{ url=$ii.thumburl; lic=$lic; title=$p.title; page=$ii.descriptionurl; rank=$rank }
    }
  }
  return @($out | Sort-Object rank)
}

function Save-Jpg($url, $dest) {
  $tmp = "$dest.raw"
  try {
    Invoke-WebRequest -Uri $url -OutFile $tmp -Headers $ua -TimeoutSec 60 -UseBasicParsing
    if ((Get-Item $tmp).Length -lt 45000) { Remove-Item $tmp -Force; return $false }
    $img = [System.Drawing.Image]::FromFile($tmp)
    if ($img.Width -lt 800) { $img.Dispose(); Remove-Item $tmp -Force; return $false }
    $img.Save($dest, [System.Drawing.Imaging.ImageFormat]::Jpeg)
    $img.Dispose()
    Remove-Item $tmp -Force
    return $true
  } catch { Remove-Item $tmp -Force -ErrorAction SilentlyContinue; return $false }
}

$credits = @()
foreach ($t in $targets) {
  $dir = Join-Path $root $t.s
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  $existing = @(Get-ChildItem "$dir\$($t.n)-*.jpg" -ErrorAction SilentlyContinue).Count
  $got = $existing
  if ($got -lt 3) {
    $titles = Get-CatTitles $t.c
    $infos = Get-Infos $titles
    foreach ($inf in $infos) {
      if ($got -ge 3) { break }
      if (Save-Jpg $inf.url "$dir\$($t.n)-$got.jpg") {
        $credits += [pscustomobject]@{ site=$t.s; file="$($t.n)-$got.jpg"; title=$inf.title; lic=$inf.lic; page=$inf.page }
        $got++
      }
    }
  }
  Write-Output ("{0}/{1}: {2} candidates" -f $t.s, $t.n, $got)
}
if ($credits.Count -gt 0) {
  $credits | ConvertTo-Json | Set-Content (Join-Path $root 'credits.json')
}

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
