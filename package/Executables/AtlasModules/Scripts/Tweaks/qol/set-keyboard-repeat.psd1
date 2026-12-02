@{
    Name        = 'Set Fast Keyboard Repeat'
    Description = 'Sets the keyboard repeat delay to the shortest value and the repeat rate to the fastest value Windows offers, so held keys repeat with less lag.'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    Registry    = @(
        @{ Path = 'HKCU\Control Panel\Keyboard'; Name = 'KeyboardDelay'; Type = 'String'; Data = '0' }
        @{ Path = 'HKCU\Control Panel\Keyboard'; Name = 'KeyboardSpeed'; Type = 'String'; Data = '31' }
    )
}
