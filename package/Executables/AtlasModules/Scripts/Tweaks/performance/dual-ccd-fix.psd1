@{
    Name        = 'Dual CCD X3D Fix'
    Description = 'When Your choices selects AMD dual CCD (like 9950X3D), imports the bundled Synez dual-CCD Balanced power plan (core parking friendly) and clears the Game DVR policy that would block Xbox Game Bar. Game Mode and Game Bar install run in the user half. Matches the SYNEZ dual CCD fix pack.'
    Option      = 'cpu-amd-dual-ccd'
    Script      = 'dual-ccd-fix.ps1'
    Registry    = @(
        @{ Path = 'HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR'; Name = 'AllowGameDVR'; Operation = 'Delete' }
    )
}
