# Downloads CC0/public-domain photo candidates from Openverse for each subject,
# then composes one labeled contact sheet per site for visual selection.
$ErrorActionPreference = 'Stop'
$root = 'C:\Users\Acer\Documents\Default Project\img-candidates'

$targets = @(
  # --- Cafe (site A) ---
  @{ s='a'; n='hero';       q='bakery pastries display counter' },
  @{ s='a'; n='interior';   q='cozy cafe interior tables' },
  @{ s='a'; n='owner';      q='woman baker apron portrait' },
  @{ s='a'; n='croissant';  q='croissants pastry' },
  @{ s='a'; n='sourdough';  q='sourdough bread loaves' },
  @{ s='a'; n='special';    q='cake slice coffee table' },
  # --- Salon (site B) ---
  @{ s='b'; n='hero';       q='hair salon interior chairs mirrors' },
  @{ s='b'; n='stylist1';   q='female hairdresser portrait' },
  @{ s='b'; n='stylist2';   q='male barber portrait' },
  @{ s='b'; n='stylist3';   q='woman hairstylist salon' },
  @{ s='b'; n='g1';         q='long wavy hair back' },
  @{ s='b'; n='g2';         q='bob haircut hairstyle' },
  @{ s='b'; n='g3';         q='red copper hair' },
  @{ s='b'; n='g4';         q='curly hair woman portrait' },
  @{ s='b'; n='g5';         q='blonde highlights hair' },
  @{ s='b'; n='g6';         q='hair updo hairstyle' }
)

function Get-Candidates($q, $destPrefix) {
  $url = 'https://api.openverse.org/v1/images/?q=' + [uri]::EscapeDataString($q) + '&page_size=12&license=cc0,pdm&category=photograph&extension=jpg'
  try { $r = Invoke-RestMethod $url -TimeoutSec 30 } catch { return 0 }
  $count = 0
  foreach ($item in $r.results) {
    if ($count -ge 3) { break }
    if (-not $item.url) { continue }
    $out = "$destPrefix-$count.jpg"
    try {
      Invoke-WebRequest -Uri $item.url -OutFile $out -TimeoutSec 45 -UseBasicParsing
      if ((Get-Item $out).Length -gt 20000) { $count++ } else { Remove-Item $out -Force }
    } catch { }
  }
  return $count
}

foreach ($t in $targets) {
  $dir = Join-Path $root $t.s
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  $n = Get-Candidates $t.q (Join-Path $dir $t.n)
  Write-Output ("{0}/{1}: {2} candidates" -f $t.s, $t.n, $n)
}

# Contact sheets per site
Add-Type -AssemblyName System.Drawing
function New-Sheet($site) {
  $dir = Join-Path $root $site
  $files = Get-ChildItem "$dir\*.jpg" | Sort-Object Name
  if ($files.Count -eq 0) { return }
  $cellW = 380; $cellH = 380; $labelH = 26; $cols = 3
  $rows = [math]::Ceiling($files.Count / $cols)
  $bmp = New-Object System.Drawing.Bitmap(($cellW * $cols), ($rows * ($cellH + $labelH)))
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.Clear([System.Drawing.Color]::FromArgb(255, 245, 245, 245))
  $font = New-Object System.Drawing.Font('Consolas', 13, [System.Drawing.FontStyle]::Bold)
  $brush = [System.Drawing.Brushes]::Black
  $fmt = [System.Drawing.StringFormat]::GenericTypographic
  for ($i = 0; $i -lt $files.Count; $i++) {
    $col = $i % $cols; $row = [math]::Floor($i / $cols)
    $x = $col * $cellW; $y = $row * ($cellH + $labelH)
    $g.DrawString($files[$i].BaseName, $font, $brush, ($x + 4), ($y + 4), $fmt)
    $img = [System.Drawing.Image]::FromFile($files[$i].FullName)
    $scale = [math]::Min($cellW / $img.Width, $cellH / $img.Height)
    $w = [int]($img.Width * $scale); $h = [int]($img.Height * $scale)
    $g.DrawImage($img, ($x + [int](($cellW - $w) / 2)), ($y + $labelH + [int](($cellH - $h) / 2)), $w, $h)
    $img.Dispose()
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
