[CmdletBinding()]
param([string]$GodotPath = $env:GODOT_BIN, [switch]$HeadlessSmoke)
$ErrorActionPreference = 'Stop'
$projectPath = $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($GodotPath)) { $GodotPath = 'C:\GodotProjects\Godot_v4.7.2\Godot_v4.7.2-stable_win64_console.exe' }
$logPath = Join-Path ([System.IO.Path]::GetTempPath()) ('godot-game-template-{0}-{1}.log' -f (Get-Date -Format 'yyyyMMdd-HHmmss'), $PID)
if (-not (Test-Path -LiteralPath $GodotPath -PathType Leaf)) { Write-Error "Godot executable not found: $GodotPath. Pass -GodotPath or set GODOT_BIN."; exit 1 }
if (-not (Test-Path -LiteralPath (Join-Path $projectPath 'project.godot') -PathType Leaf)) { Write-Error "Project file not found under script directory: $projectPath"; exit 1 }
$arguments = @('--path', $projectPath, '--log-file', $logPath)
if ($HeadlessSmoke) { $arguments += @('--headless', '--quit-after', '3') }
Write-Output "Starting Godot Game Template (HeadlessSmoke: $HeadlessSmoke)"
Write-Output "Log file: $logPath"
& $GodotPath @arguments
$exitCode = $LASTEXITCODE
Write-Output "Godot process exit code: $exitCode"
exit $exitCode
