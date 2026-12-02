# Companion of add-startup-folder-shortcut.psd1: creates the Startup Folder shortcut
# under AtlasDesktop Additional Tools (same target as the uploaded shell startup.lnk).
$ErrorActionPreference = 'Stop'

Import-AtlasModule -Name Atlas.Shortcuts

$windows = [Environment]::GetFolderPath('Windows')
$destination = Join-Path -Path $windows -ChildPath 'AtlasDesktop\8. Additional Tools\Startup Folder.lnk'
$explorer = Join-Path -Path $windows -ChildPath 'explorer.exe'
New-AtlasShortcut -Source $explorer -Destination $destination -Arguments 'shell:startup' -WorkingDir $windows
