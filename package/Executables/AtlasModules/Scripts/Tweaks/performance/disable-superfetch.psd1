@{
    Name        = 'Disable SuperFetch'
    Description = 'Turns off SuperFetch (SysMain) and ReadyBoost through the SuperFetch toggle, which suits SSD-only PCs where prefetching adds little benefit.'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    Toggle      = @(
        @{ Name = 'SuperFetch'; State = 'Disable' }
    )
}
