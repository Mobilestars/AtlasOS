@{
    Name        = 'Interrupt Affinity (AMD X3D)'
    Description = 'When Your choices selects AMD X3D, pins GPU, USB, network and audio interrupts away from core 0 on single-CCD 8-core layouts (GPU 2, USB 3, network 4, audio 5) and aligns network RSS. Matches SYNEZ Interrupt Affinity Apply-X3D.cmd. Skips when the PC has fewer cores than the layout needs.'
    Option      = 'cpu-amd-x3d'
    Script      = 'interrupt-affinity-x3d.ps1'
}
