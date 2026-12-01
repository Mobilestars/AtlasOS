@{
    Name        = 'Disable Most Frequently Used Tracking'
    Description = 'Stops Windows tracking which apps you use most often for Start and search ranking through the EdgeUI MFU policy.'
    Registry    = @(
        @{ Path = 'HKCU\Software\Policies\Microsoft\Windows\EdgeUI'; Name = 'DisableMFUTracking'; Type = 'DWord'; Data = 1 }
        @{ Path = 'HKLM\SOFTWARE\Policies\Microsoft\Windows\EdgeUI'; Name = 'DisableMFUTracking'; Type = 'DWord'; Data = 1 }
    )
}
