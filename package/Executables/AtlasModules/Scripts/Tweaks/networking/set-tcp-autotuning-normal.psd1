@{
    Name        = 'Set TCP Auto-Tuning to Normal'
    Description = 'Sets the TCP receive window auto-tuning level to normal with `netsh int tcp set global autotuninglevel=normal`, which is the Windows default and keeps upload and download throughput steady across typical networks.'
    Run         = @(
        @{ Exe = '{windir}\System32\netsh.exe'; Args = @('int', 'tcp', 'set', 'global', 'autotuninglevel=normal') }
    )
}
