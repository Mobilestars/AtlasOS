@{
    Name        = 'Disable Security and Maintenance Toasts'
    Description = 'Turns off Security and Maintenance toast notifications. Applied only when Windows Security is not kept, because those toasts include Defender and maintenance alerts.'
    Option      = 'defender-disable'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    Registry    = @(
        @{ Path = 'HKCU\Software\Microsoft\Windows\CurrentVersion\Notifications\Settings\Windows.SystemToast.SecurityAndMaintenance'; Name = 'Enabled'; Type = 'DWord'; Data = 0 }
    )
}
