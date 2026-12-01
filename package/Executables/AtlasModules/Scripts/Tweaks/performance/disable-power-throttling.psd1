@{
    Name        = 'Disable Power Throttling'
    Description = 'Turns off Windows power throttling for foreground apps, which can improve responsiveness at the cost of higher power use.'
    Registry    = @(
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling'; Name = 'PowerThrottlingOff'; Type = 'DWord'; Data = 1 }
    )
}
