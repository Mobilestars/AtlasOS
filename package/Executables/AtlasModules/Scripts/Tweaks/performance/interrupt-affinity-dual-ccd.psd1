@{
    Name        = 'Interrupt Affinity (AMD dual CCD)'
    Description = 'When Your choices selects AMD dual CCD, pins GPU, USB, network and audio interrupts to cores 8-11 so CCD0 stays freer for games, and aligns network RSS. Matches SYNEZ Interrupt Affinity Apply-Dual-CCD.cmd. Skips when the PC has fewer cores than the layout needs.'
    Option      = 'cpu-amd-dual-ccd'
    Script      = 'interrupt-affinity-dual-ccd.ps1'
}
