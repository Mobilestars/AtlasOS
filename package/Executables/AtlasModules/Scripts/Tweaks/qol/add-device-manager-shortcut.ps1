# Companion of add-device-manager-shortcut.psd1: creates the Device Manager shortcut
# under AtlasDesktop Windows Settings (same target as the uploaded Device Manager.lnk).
$ErrorActionPreference = 'Stop'

Import-AtlasModule -Name Atlas.Shortcuts

$windows = [Environment]::GetFolderPath('Windows')
$system32 = [Environment]::GetFolderPath('System')
$destination = Join-Path -Path $windows -ChildPath 'AtlasDesktop\5. Windows Settings\Device Manager.lnk'
$devmgmt = Join-Path -Path $system32 -ChildPath 'devmgmt.msc'
New-AtlasShortcut -Source $devmgmt -Destination $destination -WorkingDir $system32
