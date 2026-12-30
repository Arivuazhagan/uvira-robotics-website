<#
.SYNOPSIS
  Builds index.html from uvira-robotics.html (the one file you edit) and syncs the
  preview copy in D:\youtubeedits\uvirarobotics-site (used for the Claude artifact preview).

.EXAMPLE
  .\tools\build.ps1
#>
$repo = Split-Path $PSScriptRoot -Parent
$preview = "D:\youtubeedits\uvirarobotics-site"
$body = [IO.File]::ReadAllText("$repo\uvira-robotics.html")
$i = $body.IndexOf("<header>")
if ($i -lt 0) { throw "uvira-robotics.html has no <header> tag; cannot find where <body> starts." }
$html = "<!doctype html>`n<html lang=`"en`">`n<head>`n<meta charset=`"utf-8`">`n" +
        "<meta name=`"viewport`" content=`"width=device-width, initial-scale=1, viewport-fit=cover`">`n" +
        $body.Substring(0, $i) + "</head>`n<body>`n" + $body.Substring($i) + "`n</body>`n</html>`n"
$utf8 = New-Object Text.UTF8Encoding $false
[IO.File]::WriteAllText("$repo\index.html", $html, $utf8)
"built $repo\index.html"
if (Test-Path $preview) {
  Copy-Item "$repo\uvira-robotics.html", "$repo\index.html" $preview -Force
  New-Item -ItemType Directory -Force "$preview\img" | Out-Null
  Copy-Item "$repo\img\*" "$preview\img" -Force
  if (Test-Path "$repo\models") { New-Item -ItemType Directory -Force "$preview\models" | Out-Null; Copy-Item "$repo\models\*" "$preview\models" -Force }
  if (Test-Path "$repo\docs") { New-Item -ItemType Directory -Force "$preview\docs" | Out-Null; Copy-Item "$repo\docs\*" "$preview\docs" -Force }
  "synced preview copy in $preview"
}
