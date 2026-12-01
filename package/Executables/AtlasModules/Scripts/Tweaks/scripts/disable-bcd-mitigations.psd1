@{
    Name        = 'Disable BCD Spectre and Mitigations'
    Description = 'Turns off BCD Spectre mitigations and the BCD mitigations element when you choose to disable mitigations in Atlas Manager. Does not set nx AlwaysOff, which would disable DEP and fight the Mitigations toggle.'
    Option      = 'mitigations-disable'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    # Companion to Timer Fix.bat security BCD lines; process mitigations stay on the Mitigations toggle.
    Run         = @(
        @{ Exe = '{windir}\System32\bcdedit.exe'; Args = @('/set', 'spectremitigation', 'disabled'); IgnoreErrors = $true }
        @{ Exe = '{windir}\System32\bcdedit.exe'; Args = @('/set', 'mitigations', 'off'); IgnoreErrors = $true }
    )
}
