# --- Pritesh PowerShell Profile ---
# Safe imports (skip if not installed)
if (-not (Get-Module -ListAvailable PSReadLine)) { Install-Module PSReadLine -Scope CurrentUser -Force -AllowClobber }
Import-Module PSReadLine
if (Get-Module -ListAvailable posh-git) { Import-Module posh-git }
if (Get-Module -ListAvailable Terminal-Icons) { Import-Module Terminal-Icons }

# PSReadLine
Set-PSReadLineOption -PredictionSource HistoryAndPlugin -PredictionViewStyle ListView
Set-PSReadLineOption -EditMode Windows

# Quick aliases / helpers
Set-Alias ll Get-ChildItem
function la { Get-ChildItem -Force }
function which($name) { Get-Command $name -ErrorAction SilentlyContinue | Select-Object -First 1 }

# Prompt
Invoke-Expression (&starship init powershell)
Set-Alias o explorer.exe
# ----------------------------------
