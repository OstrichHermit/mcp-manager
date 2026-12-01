# uninstall_autostart.ps1 - Remove the MCP Manager Web Server Startup shortcut.
#
# Deletes MCP-Manager-Web.lnk from the CURRENT USER's Startup folder
# (the shortcut created by install_autostart.ps1).
# Does nothing if the shortcut is not installed.
#
# Usage:
#   powershell -ExecutionPolicy Bypass -File scripts\uninstall_autostart.ps1

$startupDir   = [Environment]::GetFolderPath('Startup')
$shortcutPath = Join-Path $startupDir 'MCP-Manager-Web.lnk'

if (Test-Path -LiteralPath $shortcutPath -PathType Leaf) {
    Remove-Item -LiteralPath $shortcutPath -Force
    Write-Host "Startup shortcut removed: $shortcutPath"
} else {
    Write-Host "Startup shortcut not found (autostart is not installed): $shortcutPath"
}
