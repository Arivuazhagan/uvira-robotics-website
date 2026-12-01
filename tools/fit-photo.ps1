<#
.SYNOPSIS
  Makes any product photo fit the website: trims empty white borders, then centres it
  on a 1200 x 900 (4:3) white canvas and saves a web JPEG into img/.

.EXAMPLE
  .\tools\fit-photo.ps1 -Source "D:\whoop frame\render.png" -Name whoop-frame
  .\tools\fit-photo.ps1 -Source "D:\launcher\photos\launcher.jpeg" -Name launch-stand-real -NoTrim

.NOTES
  -NoTrim   keep the photo as it is (use for real photos with a table or wall behind).
  Output:   img/<Name>.jpg   (and, if it exists, the same file in the preview folder below)
#>
param(
  [Parameter(Mandatory)][string]$Source,
  [Parameter(Mandatory)][string]$Name,
  [switch]$NoTrim,
  [int]$Width = 1200, [int]$Height = 900, [int]$Margin = 40, [int]$Quality = 82
)
Add-Type -AssemblyName System.Drawing
$repo = Split-Path $PSScriptRoot -Parent
$outs = @("$repo\img", "D:\youtubeedits\uvirarobotics-site\img") | Where-Object { Test-Path $_ }

$img = [Drawing.Image]::FromFile((Resolve-Path $Source))
$x = 0; $y = 0; $w = $img.Width; $h = $img.Height

if (-not $NoTrim) {
  # find the bounding box of non-white pixels on a small copy (fast), then scale it back up
  $sw = [Math]::Min(400, $img.Width); $sh = [int]($img.Height * $sw / $img.Width)
  $small = New-Object Drawing.Bitmap $sw, $sh
  $sg = [Drawing.Graphics]::FromImage($small); $sg.Clear([Drawing.Color]::White); $sg.DrawImage($img, 0, 0, $sw, $sh); $sg.Dispose()
  $minX = $sw; $minY = $sh; $maxX = -1; $maxY = -1
  for ($py = 0; $py -lt $sh; $py++) { for ($px = 0; $px -lt $sw; $px++) {
    $c = $small.GetPixel($px, $py)
    if ($c.R -lt 240 -or $c.G -lt 240 -or $c.B -lt 240) {
      if ($px -lt $minX) { $minX = $px }; if ($px -gt $maxX) { $maxX = $px }
      if ($py -lt $minY) { $minY = $py }; if ($py -gt $maxY) { $maxY = $py } } } }
  $small.Dispose()
  if ($maxX -ge 0) {
    $k = $img.Width / $sw
    $x = [Math]::Max(0, [int](($minX - 1) * $k)); $y = [Math]::Max(0, [int](($minY - 1) * $k))
    $w = [Math]::Min($img.Width - $x, [int](($maxX - $minX + 3) * $k)); $h = [Math]::Min($img.Height - $y, [int](($maxY - $minY + 3) * $k))
  }
}

$scale = [Math]::Min(($Width - 2 * $Margin) / $w, ($Height - 2 * $Margin) / $h)
$dw = [int]($w * $scale); $dh = [int]($h * $scale)
$bmp = New-Object Drawing.Bitmap $Width, $Height
$g = [Drawing.Graphics]::FromImage($bmp); $g.Clear([Drawing.Color]::White); $g.InterpolationMode = 'HighQualityBicubic'
$dest = New-Object Drawing.Rectangle -ArgumentList ([int](($Width - $dw) / 2)), ([int](($Height - $dh) / 2)), $dw, $dh
$src  = New-Object Drawing.Rectangle -ArgumentList $x, $y, $w, $h
$g.DrawImage($img, $dest, $src, [Drawing.GraphicsUnit]::Pixel)

$enc = @([Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object { $_.MimeType -eq 'image/jpeg' })[0]
$p = New-Object Drawing.Imaging.EncoderParameters(1)
$p.Param[0] = New-Object Drawing.Imaging.EncoderParameter([Drawing.Imaging.Encoder]::Quality, [long]$Quality)
foreach ($o in $outs) { $bmp.Save("$o\$Name.jpg", $enc, $p); "saved $o\$Name.jpg" }
$g.Dispose(); $bmp.Dispose(); $img.Dispose()
