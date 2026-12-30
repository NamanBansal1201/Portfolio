Add-Type -AssemblyName System.Drawing
$dir = 'C:\Users\Acer\Documents\Default Project\img-candidates\b'
$all = Get-ChildItem $dir -Filter '*-b*.jpg'
$seen = @{}
$files = @()
foreach ($f in ($all | Sort-Object Length)) {
  if (-not $seen.ContainsKey($f.Length)) { $seen[$f.Length] = $true; $files += $f }
}
Write-Output ('unique burst files: ' + $files.Count)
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
    $s = [math]::Min($cellW / $img.Width, $cellH / $img.Height)
    $w = [int]($img.Width * $s); $h = [int]($img.Height * $s)
    $g.DrawImage($img, ($x + [int](($cellW - $w) / 2)), ($y + $labelH + [int](($cellH - $h) / 2)), $w, $h)
    $img.Dispose()
  } catch { }
}
$g.Dispose()
$bmp.Save('C:\Users\Acer\Documents\Default Project\img-candidates\sheet-b2.png', [System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose()
Write-Output 'done'
