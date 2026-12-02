@{
    Name        = 'Interrupt Affinity (Intel)'
    Description = 'When Your choices selects Intel, pins GPU, USB, network and audio interrupts to P-cores 2-5 away from core 0 and aligns network RSS. Matches SYNEZ Interrupt Affinity Apply-Intel.cmd. Skips when the PC has fewer cores than the layout needs.'
    Option      = 'cpu-intel'
    Script      = 'interrupt-affinity-intel.ps1'
}
