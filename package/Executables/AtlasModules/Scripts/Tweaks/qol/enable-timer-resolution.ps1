# Companion of enable-timer-resolution.psd1: puts SetTimerResolution into the Default
# User Startup folder (shell:startup), matching community packs that drop a shortcut
# there. GlobalTimerResolutionRequests is set by the tweak's Registry entries.
# The installing user and later accounts get the same shortcut from Initialize-NewUser.
$ErrorActionPreference = 'Stop'

Import-AtlasModule -Name Atlas.Shortcuts
Import-AtlasModule -Name Atlas.Registry

$windows = [Environment]::GetFolderPath('Windows')
$exe = Join-Path -Path $windows -ChildPath 'AtlasModules\Tools\SetTimerResolution.exe'
if (-not (Test-Path -LiteralPath $exe -PathType Leaf)) {
    throw "SetTimerResolution.exe is missing at '$exe'."
}

# FOLDERID_Startup — the per-user Startup folder that shell:startup opens.
$startupFolderId = 'B97D20BB-77E5-4418-A6D2-57CD284B9987'
$startup = Get-UserPath -FolderID $startupFolderId
$destination = Join-Path -Path $startup -ChildPath 'SetTimerResolution.lnk'
$workingDir = Split-Path -Path $exe -Parent
New-AtlasShortcut -Source $exe -Destination $destination `
    -Arguments '--resolution 5060 --no-console' -WorkingDir $workingDir
