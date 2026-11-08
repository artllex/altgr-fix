param(
    [string]$AutoHotkeyRoot = (Join-Path $env:ProgramFiles 'AutoHotkey'),
    [string]$InnoCompiler = (Join-Path $env:LOCALAPPDATA 'Programs\Inno Setup 6\ISCC.exe')
)
$ErrorActionPreference = 'Stop'
$sourceRoot = $PSScriptRoot
$buildRoot = [IO.Path]::GetFullPath((Join-Path $sourceRoot '..\builds\0.2.0'))
$ahkRoot = $AutoHotkeyRoot
$ahk = Join-Path $ahkRoot 'v2\AutoHotkey64.exe'
$compiler = Join-Path $ahkRoot 'Compiler\Ahk2Exe.exe'
$inno = $InnoCompiler
$script = Join-Path $sourceRoot 'ChatGPT-ClickGuard.ahk'
$icon = Join-Path $sourceRoot 'assets\altgr-fix.ico'
New-Item -ItemType Directory -Path $buildRoot -Force | Out-Null
$validation = Start-Process $ahk -ArgumentList @('/ErrorStdOut','/Validate',('"'+$script+'"')) -Wait -PassThru -WindowStyle Hidden
if ($validation.ExitCode -ne 0) { throw 'Script validation failed.' }
$compile = Start-Process $compiler -ArgumentList @('/in',('"'+$script+'"'),'/out',('"'+$buildRoot+'\ALTGR FIX.exe"'),'/base',('"'+$ahk+'"'),'/icon',('"'+$icon+'"'),'/silent','verbose') -Wait -PassThru -WindowStyle Hidden
if ($compile.ExitCode -ne 0) { throw 'Application compilation failed.' }
& $inno /Q (Join-Path $sourceRoot 'installer\ALTGR-FIX.iss')
if ($LASTEXITCODE -ne 0) { throw 'Installer compilation failed.' }
Get-FileHash -LiteralPath (Join-Path $buildRoot 'ALTGR-FIX-Setup-0.2.0.exe') -Algorithm SHA256