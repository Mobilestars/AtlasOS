@{
    Name        = 'Dual CCD X3D Fix (user)'
    Description = 'Installing-user half of the dual CCD fix: Game Mode on, Game DVR recording off, Game Bar policy cleared, and Xbox Game Bar installed for this account when missing.'
    Option      = 'cpu-amd-dual-ccd'
    RunAs       = 'User'
    Script      = 'dual-ccd-fix-user.ps1'
    Registry    = @(
        @{ Path = 'HKCU\Software\Microsoft\GameBar'; Name = 'AutoGameModeEnabled'; Type = 'DWord'; Data = 1 }
        @{ Path = 'HKCU\Software\Microsoft\GameBar'; Name = 'AllowAutoGameMode'; Type = 'DWord'; Data = 1 }
        @{ Path = 'HKCU\System\GameConfigStore'; Name = 'GameDVR_Enabled'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR'; Name = 'AppCaptureEnabled'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKCU\Software\Policies\Microsoft\Windows\GameBar'; Name = 'AllowGameBar'; Operation = 'Delete' }
    )
}
