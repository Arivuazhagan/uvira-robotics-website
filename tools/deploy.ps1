<#
.SYNOPSIS
  Puts the current site live on www.uvirarobotics.com.

  The live site is the Vercel project "uvirarobotics" (Hobby plan, owner roboticsuvira),
  which deploys github.com/roboticsuvira/uvirarobotics on every push to main.
  This script copies this repo's site files into that repo and pushes.

  Vercel Hobby only deploys commits authored by the owner, so the commit is authored
  as roboticsuvira (its GitHub noreply address). Pushing uses this PC's git login
  (Arivuazhagan, a collaborator with write access).

  The old React site is kept on branch old-site-backup of that repo.

.EXAMPLE
  .\tools\build.ps1 ; .\tools\deploy.ps1 -Message "Update prices"
#>
param([string]$Message = "Update site")
$ErrorActionPreference = "Stop"
$repo = Split-Path $PSScriptRoot -Parent
$live = "D:\uvira-live"

if (-not (Test-Path "$live\.git")) { git clone -q https://github.com/roboticsuvira/uvirarobotics.git $live }
Push-Location $live
try {
  git fetch -q origin; git reset -q --hard origin/main
  Get-ChildItem -Force | Where-Object { $_.Name -ne '.git' } | Remove-Item -Recurse -Force
  Get-ChildItem $repo -Force | Where-Object { $_.Name -ne '.git' } | Copy-Item -Destination $live -Recurse -Force
  git add -A
  if (-not (git status --porcelain)) { "Nothing changed; the live site is already up to date."; return }
  git -c user.name="roboticsuvira" -c user.email="290009240+roboticsuvira@users.noreply.github.com" commit -q -m $Message
  git push -q origin main
  "Pushed. Vercel deploys in about 10 seconds: https://www.uvirarobotics.com"
} finally { Pop-Location }
