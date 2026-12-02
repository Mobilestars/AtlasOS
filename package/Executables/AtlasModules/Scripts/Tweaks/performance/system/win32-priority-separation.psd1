@{
    Name        = 'CPU Scheduler (SYNEZ Short)'
    Description = 'Sets Win32PrioritySeparation to 0x24 through the Win32PrioritySeparation toggle: short, variable time slices with 1:1 foreground and background quantums (SYNEZ-OS recommended). AtlasDesktop CPU Scheduler also offers 0x26 foreground boost, 0x28 short fixed, and the Windows 0x02 default for A/B testing.'
    Toggle      = @(
        @{ Name = 'Win32PrioritySeparation'; State = 'SynezShort' }
    )
}
