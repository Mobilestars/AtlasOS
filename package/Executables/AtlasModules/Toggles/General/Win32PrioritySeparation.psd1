@{
    Name        = 'Win32PrioritySeparation'
    Description = 'Sets Win32PrioritySeparation (CPU scheduler quantum): SYNEZ short 1:1 (0x24), foreground boost 3:1 (0x26), short fixed consistency (0x28), or the Windows default (0x02). A reboot applies the choice. Start with SYNEZ short and compare 1% lows if you try the others.'
    Elevation   = 'Admin'
    States      = @(
        @{
            Name       = 'SynezShort'
            StateValue = 0
            Launcher   = '3. General Configuration\CPU Scheduler\SYNEZ Short 0x24 (default).cmd'
            Reboot     = 'Recommend'
            Registry   = @(
                @{ Path = 'HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl'; Name = 'Win32PrioritySeparation'; Type = 'DWord'; Data = 36 }
            )
        }
        @{
            Name       = 'ForegroundBoost'
            StateValue = 1
            Launcher   = '3. General Configuration\CPU Scheduler\Foreground Boost 0x26.cmd'
            Reboot     = 'Recommend'
            Registry   = @(
                @{ Path = 'HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl'; Name = 'Win32PrioritySeparation'; Type = 'DWord'; Data = 38 }
            )
        }
        @{
            Name       = 'Consistency'
            StateValue = 2
            Launcher   = '3. General Configuration\CPU Scheduler\Consistency 0x28.cmd'
            Reboot     = 'Recommend'
            Registry   = @(
                @{ Path = 'HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl'; Name = 'Win32PrioritySeparation'; Type = 'DWord'; Data = 40 }
            )
        }
        @{
            Name       = 'WindowsDefault'
            StateValue = 3
            Launcher   = '3. General Configuration\CPU Scheduler\Windows Default 0x02.cmd'
            Reboot     = 'Recommend'
            Registry   = @(
                @{ Path = 'HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl'; Name = 'Win32PrioritySeparation'; Type = 'DWord'; Data = 2 }
            )
        }
    )
}
