@{
    Name        = 'Disable Smart Clipboard'
    Description = 'Turns off Smart Clipboard suggested actions, so Windows doesn''t offer actions based on what you copy.'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    Registry    = @(
        @{ Path = 'HKCU\Software\Microsoft\Windows\CurrentVersion\SmartActionPlatform\SmartClipboard'; Name = 'Disabled'; Type = 'DWord'; Data = 1 }
    )
}
