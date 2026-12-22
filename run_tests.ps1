[CmdletBinding()]
param([string]$GodotPath = $env:GODOT_BIN)
$ErrorActionPreference = 'Stop'
$projectPath = $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($GodotPath)) { $GodotPath = 'C:\GodotProjects\Godot_v4.7.2\Godot_v4.7.2-stable_win64_console.exe' }
if (-not (Test-Path -LiteralPath $GodotPath -PathType Leaf)) { Write-Error "Godot executable not found: $GodotPath. Pass -GodotPath or set GODOT_BIN."; exit 1 }
if (-not (Test-Path -LiteralPath (Join-Path $projectPath 'project.godot') -PathType Leaf)) { Write-Error "Project file not found under script directory: $projectPath"; exit 1 }
$godotDataPath = Join-Path $projectPath '.godot'
$appDataPath = Join-Path $godotDataPath 'appdata'
$localAppDataPath = Join-Path $godotDataPath 'localappdata'
New-Item -ItemType Directory -Force -Path $appDataPath, $localAppDataPath | Out-Null
$env:APPDATA = $appDataPath
$env:LOCALAPPDATA = $localAppDataPath
& $GodotPath --headless --path $projectPath -s 'res://addons/gut/gut_cmdln.gd' -gdir='res://test/unit' -ginclude_subdirs -gexit
$gutExitCode = $LASTEXITCODE
Write-Output "GUT process exit code: $gutExitCode"
exit $gutExitCode
