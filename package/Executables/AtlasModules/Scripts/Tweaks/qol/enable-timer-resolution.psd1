@{
    Name        = 'Enable Timer Resolution at Logon'
    Description = 'Sets GlobalTimerResolutionRequests and places a SetTimerResolution shortcut in the Default User Startup folder (shell:startup), so the patched Atlas tool runs at logon with `--resolution 5060 --no-console`. Initialize-NewUser adds the same shortcut for the installing user and later accounts. Does not register the Force Timer Resolution scheduled task, to avoid starting the tool twice.'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    Registry    = @(
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel'; Name = 'GlobalTimerResolutionRequests'; Type = 'DWord'; Data = 1 }
    )
    Script      = 'enable-timer-resolution.ps1'
}
