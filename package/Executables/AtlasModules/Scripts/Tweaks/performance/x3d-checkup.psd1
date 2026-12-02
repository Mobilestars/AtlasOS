@{
    Name        = 'X3D Health Check'
    Description = 'When Your choices selects AMD X3D, scans EXPO, BIOS age, chipset software, WHEA errors, Memory Integrity, the power plan, and dual-CCD items (core parking, V-Cache driver, Game Bar, Game Mode). Applies the fixes Atlas can make itself (Game Mode, dual-CCD core parking, Memory Integrity when VBS is already being turned off, Synez power plan when Turn off power saving was chosen). Remaining issues are written for the first-boot notice after install.'
    Option      = 'cpu-amd-x3d'
    Script      = 'x3d-checkup.ps1'
}
