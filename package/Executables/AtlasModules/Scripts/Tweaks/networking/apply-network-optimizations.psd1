@{
    Name        = 'Apply Network Optimizations'
    Description = 'Applies TCP, IP and SMB registry and netsh settings from community network optimization scripts: disables MMCSS network throttling, tunes TCP globals for lower latency, sets Tcpip service-provider priorities, and hardens LanmanServer share parameters. Skips stack resets, a hard-coded Ethernet MTU, Delivery Optimization (already a toggle) and full IPv6 disable; Teredo and ISATAP stay off.'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    Registry    = @(
        # 0xFFFFFFFF disables the multimedia network throttling index.
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile'; Name = 'NetworkThrottlingIndex'; Type = 'DWord'; Data = 4294967295 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\Ndis\Parameters'; Name = 'RssBaseCpu'; Type = 'DWord'; Data = 1 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'DefaultTTL'; Type = 'DWord'; Data = 64 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'Tcp1323Opts'; Type = 'DWord'; Data = 1 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'TcpMaxDupAcks'; Type = 'DWord'; Data = 2 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'SackOpts'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'MaxUserPort'; Type = 'DWord'; Data = 65534 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'TcpTimedWaitDelay'; Type = 'DWord'; Data = 30 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\ServiceProvider'; Name = 'LocalPriority'; Type = 'DWord'; Data = 4 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\ServiceProvider'; Name = 'HostsPriority'; Type = 'DWord'; Data = 5 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\ServiceProvider'; Name = 'DnsPriority'; Type = 'DWord'; Data = 6 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\ServiceProvider'; Name = 'NetbtPriority'; Type = 'DWord'; Data = 7 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Winsock'; Name = 'MinSockAddrLength'; Type = 'DWord'; Data = 16 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Winsock'; Name = 'MaxSockAddrLength'; Type = 'DWord'; Data = 16 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters'; Name = 'autodisconnect'; Type = 'DWord'; Data = 4294967295 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters'; Name = 'Size'; Type = 'DWord'; Data = 3 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters'; Name = 'EnableOplocks'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters'; Name = 'IRPStackSize'; Type = 'DWord'; Data = 20 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters'; Name = 'SharingViolationDelay'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters'; Name = 'SharingViolationRetries'; Type = 'DWord'; Data = 0 }
    )
    Run         = @(
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'tcp', 'set', 'global', 'ecncapability=disabled') }
        # DCA and NetDMA are obsolete on many Windows 10/11 builds.
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'tcp', 'set', 'global', 'dca=enabled'); IgnoreErrors = $true }
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'tcp', 'set', 'global', 'netdma=enabled'); IgnoreErrors = $true }
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'tcp', 'set', 'global', 'rsc=disabled') }
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'tcp', 'set', 'global', 'rss=enabled') }
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'tcp', 'set', 'global', 'timestamps=disabled') }
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'tcp', 'set', 'global', 'initialRto=2000') }
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'tcp', 'set', 'global', 'nonsackrttresiliency=disabled') }
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'tcp', 'set', 'global', 'maxsynretransmissions=2') }
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'tcp', 'set', 'security', 'mpp=disabled'); IgnoreErrors = $true }
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'tcp', 'set', 'security', 'profiles=disabled'); IgnoreErrors = $true }
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'tcp', 'set', 'heuristics', 'disabled') }
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'ip', 'set', 'global', 'neighborcachelimit=4096') }
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'tcp', 'set', 'supplemental', 'Internet', 'congestionprovider=ctcp'); IgnoreErrors = $true }
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'ip', 'set', 'global', 'taskoffload=disabled') }
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'isatap', 'set', 'state', 'disabled') }
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'teredo', 'set', 'state', 'disabled') }
    )
    Script      = 'apply-network-optimizations.ps1'
}
