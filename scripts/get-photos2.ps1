# v2 photo fetcher: Wikimedia Commons (search + category fallback), license filter,
# UA set, jpeg conversion, contact sheets. Candidates -> img-candidates/<site>/
$ErrorActionPreference = 'Stop'
$root = 'C:\Users\Acer\Documents\Default Project\img-candidates'
$ua = @{ 'User-Agent' = 'NamanDemoSites/1.0 (demo project; contact demo@example.com)' }
Add-Type -AssemblyName System.Drawing

$targets = @(
  @{ s='a'; n='hero';      q='fresh croissants pastry plate';   c=@('Croissants','Bakery products') },
  @{ s='a'; n='interior';  q='cafe interior tables chairs';     c=@('Interiors of cafés','Café interiors') },
  @{ s='a'; n='owner';     q='woman baker apron';               c=@('Bakers','Women bakers') },
  @{ s='a'; n='special';   q='cake slice plate coffee';         c=@('Cake slices','Coffee and cake') },
  @{ s='b'; n='hero';      q='hair salon interior';             c=@('Hair salons','Barbershops') },
  @{ s='b'; n='stylist1';  q='hairdresser woman working';       c=@('Hairdressers','Female hairdressers') },
  @{ s='b'; n='stylist2';  q='barber man portrait';             c=@('Barbers','Male barbers') },
  @{ s='b'; n='stylist3';  q='hairstylist woman salon';         c=@('Hairdressers','Female hairdressers') },
  @{ s='b'; n='g1';        q='long wavy hair woman back';       c=@('Long hair','Wavy hair') },
  @{ s='b'; n='g2';        q='bob haircut';                     c=@('Bob haircut','Hairstyles') },
  @{ s='b'; n='g3';        q='red hair woman portrait';         c=@('Red-haired women','Red hair') },
  @{ s='b'; n='g4';        q='curly hair woman';                c=@('Curly hair','Curly-haired women') },
  @{ s='b'; n='g5';        q='blonde hair highlights';          c=@('Blond hair','Blondes') },
  @{ s='b'; n='g6';        q='hair updo hairstyle';             c=@('Updos','Hairstyles') }
)

function Get-PageTitles($q) {
  for ($i = 0; $i -lt 4; $i++) {
    try {
      $u = 'https://commons.wikimedia.org/w/api.php?action=query&generator=search&gsrsearch=' + [uri]::EscapeDataString("filetype:bitmap $q") + '&gsrnamespace=6&gsrlimit=14&format=json'
      $r = Invoke-RestMethod $u -Headers $ua -TimeoutSec 30
      if ($r.query.pages) { return @($r.query.pages | ForEach-Object { $_.title }) }
    } catch { }
    Start-Sleep -Seconds 6
  }
  return @()
}
function Get-CategoryTitles($cats) {
  foreach ($c in $cats) {
    try {
      $u = 'https://commons.wikimedia.org/w/api.php?action=query&generator=categorymembers&gcmtitle=' + [uri]::EscapeDataString("Category:$c") + '&gcmtype=file&gcmlimit=20&format=json'
      $r = Invoke-RestMethod $u -Headers $ua -TimeoutSec 30
      if ($r.query.pages) { return @($r.query.pages | ForEach-Object { $_.title }) }
    } catch { }
  }
  return @()
}
function Get-Info($titles) {
  if ($titles.Count -eq 0) { return @() }
  $out = @()
  for ($i = 0; $i -lt $titles.Count; $i += 25) {
    $batch = $titles[$i..([math]::Min($i + 24, $titles.Count - 1))]
    $u = 'https://commons.wikimedia.org/w/api.php?action=query&titles=' + [uri]::EscapeDataString(($batch -join '|')) + '&prop=imageinfo&iiprop=url|mime|extmetadata&iiurlwidth=1600&format=json'
    try { $r = Invoke-RestMethod $u -Headers $ua -TimeoutSec 30 } catch { continue }
    foreach ($p in $r.query.pages.PSObject.Properties.Value) {
      if (-not $p.imageinfo) { continue }
      $ii = $p.imageinfo[0]
      if ($ii.mime -ne 'image/jpeg') { continue }
      $lic = $ii.extmetadata.LicenseShortName.value
      if ($lic -match 'CC0|Public domain|CC BY 4|CC BY 3|CC BY 2|CC BY-SA 4|CC BY-SA 3') {
        $out += [pscustomobject]@{ url=$ii.thumburl; lic=$lic; title=$p.title; page=$ii.descriptionurl }
      }
    }
  }
  # prefer CC0/PDM first
  return @($out | Sort-Object { if ($_.lic -match 'CC0|Public domain') { 0 } else { 1 } })
}

function Save-Jpg($url, $dest) {
  $tmp = "$dest.raw"
  Invoke-WebRequest -Uri $url -OutFile $tmp -Headers $ua -TimeoutSec 60 -UseBasicParsing
  if ((Get-Item $tmp).Length -lt 40000) { Remove-Item $tmp -Force; return $false }
  try {
    $img = [System.Drawing.Image]::FromFile($tmp)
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
  $existing = (Get-ChildItem "$dir\$($t.n)-*.jpg" -ErrorAction SilentlyContinue).Count
  if ($existing -ge 3) { Write-Output ("skip {0}/{1} (have {2})" -f $t.s, $t.n, $existing); continue }
  $titles = Get-PageTitles $t.q
  if ($titles.Count -lt 3) { $titles = $titles + (Get-CategoryTitles $t.c) }
  $infos = Get-Info $titles
  $got = $existing
  foreach ($inf in $infos) {
    if ($got -ge 3) { break }
    if (Save-Jpg $inf.url "$dir\$($t.n)-$got.jpg") {
      $credits += [pscustomobject]@{ site=$t.s; file="$($t.n)-$got.jpg"; title=$inf.title; lic=$inf.lic; page=$inf.page }
      $got++
    }
  }
  Write-Output ("{0}/{1}: {2} candidates" -f $t.s, $t.n, $got)
}
if ($credits.Count -gt 0) {
  $credits | ConvertTo-Json | Add-Content (Join-Path $root 'credits.json')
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
  $sheet = Join-Path $root "sheet-$site.png"
  $bmp.Save($sheet, [System.Drawing.Imaging.ImageFormat]::Png)
  $bmp.Dispose()
  Write-Output "sheet: $sheet"
}
New-Sheet 'a'
New-Sheet 'b'
Write-Output 'DONE'
