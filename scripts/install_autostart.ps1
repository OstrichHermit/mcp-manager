# install_autostart.ps1 - Start MCP Manager Web Server automatically on logon (Windows).
#
# Creates a shortcut in the CURRENT USER's Startup folder:
#   MCP-Manager-Web.lnk -> <project>\web\start-web.bat  (minimized window)
#
# Usage:
#   powershell -ExecutionPolicy Bypass -File scripts\install_autostart.ps1
#
# Once the Web Server is up, it launches every "not running" service by itself,
# controlled by the top-level "autostart" / "autostart_delay" keys in proxy\config.yaml
# (enabled by default). Results are written to logs\web_server.log.
#
# To undo, run scripts\uninstall_autostart.ps1.

$ErrorActionPreference = 'Stop'

# Project root = scripts\..  (resolved to an absolute path)
$projectRoot = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).Path
$targetBat   = Join-Path $projectRoot 'web\start-web.bat'

if (-not (Test-Path -LiteralPath $targetBat -PathType Leaf)) {
    Write-Host "[ERROR] Target script not found: $targetBat" -ForegroundColor Red
    exit 1
}

$startupDir   = [Environment]::GetFolderPath('Startup')
$shortcutPath = Join-Path $startupDir 'MCP-Manager-Web.lnk'

$shell    = New-Object -ComObject WScript.Shell
$shortcut = $shell.CreateShortcut($shortcutPath)
$shortcut.TargetPath       = $targetBat
$shortcut.WorkingDirectory = $projectRoot
$shortcut.WindowStyle      = 7   # 7 = Minimized window
$shortcut.Description      = 'MCP Manager Web Server (autostart)'
$shortcut.Save()

Write-Host "Startup shortcut created: $shortcutPath"
Write-Host "  Target      : $targetBat"
Write-Host "  Working dir : $projectRoot"
