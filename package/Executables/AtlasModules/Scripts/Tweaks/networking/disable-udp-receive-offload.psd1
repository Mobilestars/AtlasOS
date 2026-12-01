@{
    Name        = 'Disable UDP Receive Offload'
    Description = 'Turns off UDP Receive Offload (URO) with `netsh int udp set global uro=disabled`, so the CPU handles UDP receive instead of the network adapter. That can reduce latency and stuttering in games and other UDP traffic on some adapters.'
    Run         = @(
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'udp', 'set', 'global', 'uro=disabled') }
    )
}
