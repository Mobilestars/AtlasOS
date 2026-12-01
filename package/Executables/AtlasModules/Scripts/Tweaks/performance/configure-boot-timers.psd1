@{
    Name        = 'Configure Boot Timers'
    Description = 'Disables dynamic tick, clears platform clock and platform tick BCD values, turns off firmware PCI settings for the boot entry, and sets TSC sync policy to Enhanced, so the kernel uses a steady timer configuration that some gaming and low-latency setups prefer.'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    # https://learn.microsoft.com/windows-hardware/drivers/devtest/bcdedit--set
    Run         = @(
        @{ Exe = '{windir}\System32\bcdedit.exe'; Args = @('/set', 'disabledynamictick', 'yes') }
        # deletevalue fails when the element is already absent.
        @{ Exe = '{windir}\System32\bcdedit.exe'; Args = @('/deletevalue', 'useplatformclock'); IgnoreErrors = $true }
        @{ Exe = '{windir}\System32\bcdedit.exe'; Args = @('/deletevalue', 'useplatformtick'); IgnoreErrors = $true }
        @{ Exe = '{windir}\System32\bcdedit.exe'; Args = @('/set', 'usefirmwarepcisettings', 'false'); IgnoreErrors = $true }
        @{ Exe = '{windir}\System32\bcdedit.exe'; Args = @('/set', 'tscsyncpolicy', 'Enhanced'); IgnoreErrors = $true }
    )
}
