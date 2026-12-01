@{
    Name        = 'Disable Transparency'
    Description = 'Turns off transparency effects in Windows, including the taskbar and Start menu acrylic effect.'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    Registry    = @(
        @{ Path = 'HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize'; Name = 'EnableTransparency'; Type = 'DWord'; Data = 0 }
    )
}
