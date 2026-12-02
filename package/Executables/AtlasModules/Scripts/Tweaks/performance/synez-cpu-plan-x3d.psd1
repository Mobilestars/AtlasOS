@{
    Name        = 'SYNEZ CPU Scheduler (AMD X3D)'
    Description = 'When Your choices selects AMD X3D, creates and activates the SYNEZ CPU Scheduler power plan with core parking off, max energy preference, Aggressive boost and throttle states off. Matches Apply-SYNEZ-CPU-Plan.cmd for single-CCD X3D. Dual CCD keeps parking through its own Balanced plan instead.'
    Option      = 'cpu-amd-x3d'
    Script      = 'synez-cpu-plan.ps1'
}
