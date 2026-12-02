# Companion of install-set-timer-resolution-root.psd1: copies Atlas's verified
# SetTimerResolution.exe to the system drive root (typically C:\SetTimerResolution.exe),
# matching community packs that ship that path. Does not replace the AtlasModules copy
# used by the Force Timer Resolution scheduled task.
$ErrorActionPreference = 'Stop'

$windows = [Environment]::GetFolderPath('Windows')
$source = Join-Path -Path $windows -ChildPath 'AtlasModules\Tools\SetTimerResolution.exe'
if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
    throw "SetTimerResolution.exe is missing at '$source'."
}

$systemDrive = [Environment]::GetEnvironmentVariable('SystemDrive')
if ([string]::IsNullOrWhiteSpace($systemDrive)) {
    throw 'SystemDrive is not set; cannot install SetTimerResolution.exe to the drive root.'
}

$destination = Join-Path -Path $systemDrive -ChildPath 'SetTimerResolution.exe'
Copy-Item -LiteralPath $source -Destination $destination -Force
