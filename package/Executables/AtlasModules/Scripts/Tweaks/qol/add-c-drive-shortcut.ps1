# Companion of add-c-drive-shortcut.psd1: creates the C Drive shortcut under
# AtlasDesktop Additional Tools (same target as the uploaded C Drive.lnk).
$ErrorActionPreference = 'Stop'

Import-AtlasModule -Name Atlas.Shortcuts

$windows = [Environment]::GetFolderPath('Windows')
$systemDrive = [Environment]::GetEnvironmentVariable('SystemDrive')
if ([string]::IsNullOrWhiteSpace($systemDrive)) {
    throw 'SystemDrive is not set; cannot create the C Drive shortcut.'
}
$driveRoot = Join-Path -Path $systemDrive -ChildPath '\'
$destination = Join-Path -Path $windows -ChildPath 'AtlasDesktop\8. Additional Tools\C Drive.lnk'
$explorer = Join-Path -Path $windows -ChildPath 'explorer.exe'
New-AtlasShortcut -Source $driveRoot -Destination $destination -WorkingDir $driveRoot
