@{
    Name        = 'SYNEZ CPU Scheduler (AMD 6 cores)'
    Description = 'When Your choices selects AMD 6 cores, creates and activates the SYNEZ CPU Scheduler power plan with core parking off, max energy preference, Aggressive boost and throttle states off. Matches Apply-SYNEZ-CPU-Plan.cmd. Dual CCD keeps parking through its own Balanced plan instead.'
    Option      = 'cpu-amd-6-cores'
    Script      = 'synez-cpu-plan.ps1'
}
