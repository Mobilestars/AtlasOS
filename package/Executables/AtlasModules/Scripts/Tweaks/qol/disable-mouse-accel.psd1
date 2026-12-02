@{
    Name          = 'Disable Mouse Acceleration'
    Description   = 'Turns off mouse acceleration (Enhance pointer precision), so the pointer moves the same distance for the same mouse movement at any speed. Skipped on laptops and other portable PCs, where touchpads often need the Windows curves.'
    SkipOnLaptop  = $true
    OnUpgrade     = 'Once'
    Since         = '0.4.1'
    Registry      = @(
        @{ Path = 'HKCU\Control Panel\Mouse'; Name = 'MouseSpeed'; Type = 'String'; Data = '0' }
        @{ Path = 'HKCU\Control Panel\Mouse'; Name = 'MouseThreshold1'; Type = 'String'; Data = '0' }
        @{ Path = 'HKCU\Control Panel\Mouse'; Name = 'MouseThreshold2'; Type = 'String'; Data = '0' }
    )
}
