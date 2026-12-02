@{
    Name        = 'Interrupt Affinity (AMD 6 cores)'
    Description = 'When Your choices selects AMD 6 cores, pins GPU, USB, network and audio interrupts away from core 0 (GPU 2, USB 3, network and audio 4) and aligns network RSS. Matches SYNEZ Interrupt Affinity Apply-6-Core.cmd. Skips when the PC has fewer cores than the layout needs.'
    Option      = 'cpu-amd-6-cores'
    Script      = 'interrupt-affinity-6-core.ps1'
}
