@{
    Name        = 'Configure Scheduler Timers'
    Description = 'Sets DistributeTimers so timer interrupts can spread across cores, and clears CoalescingTimerInterval so Windows does not batch timer wakes for power saving. GlobalTimerResolutionRequests, Win32PrioritySeparation (SYNEZ 0x24 by default) and SystemResponsiveness stay on their existing tweaks.'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    Registry    = @(
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel'; Name = 'DistributeTimers'; Type = 'DWord'; Data = 1 }
        @{ Path = 'HKLM\SYSTEM\CurrentControlSet\Control\Power'; Name = 'CoalescingTimerInterval'; Type = 'DWord'; Data = 0 }
    )
}
