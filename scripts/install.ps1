# Installs this VS Code setup on Windows.
# Run from the repo folder:  powershell -ExecutionPolicy Bypass -File scripts\install.ps1
$ErrorActionPreference = "Stop"
$repo   = Split-Path -Parent $PSScriptRoot
$target = Join-Path $env:APPDATA "Code\User\settings.json"

New-Item -ItemType Directory -Force (Split-Path $target) | Out-Null
if (Test-Path $target) {
    $backup = "$target.backup-$(Get-Date -Format yyyyMMdd-HHmmss)"
    Copy-Item $target $backup
    Write-Host "Old settings saved to $backup"
}
Copy-Item (Join-Path $repo "settings.json") $target -Force
Write-Host "settings.json installed to $target"

if (Get-Command code -ErrorAction SilentlyContinue) {
    Get-Content (Join-Path $repo "extensions.txt") | Where-Object { $_.Trim() } | ForEach-Object {
        code --install-extension $_.Trim() --force
    }
} else {
    Write-Host "The 'code' command was not found. Install the extensions in extensions.txt by hand."
}
Write-Host "Done. Restart VS Code."
