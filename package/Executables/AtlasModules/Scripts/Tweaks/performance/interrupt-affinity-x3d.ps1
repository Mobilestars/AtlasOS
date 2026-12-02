# Companion of interrupt-affinity-x3d.psd1: SYNEZ single-CCD X3D interrupt affinity
# (7800X3D / 9800X3D / 9850X3D style: GPU 2, USB 3, network 4, audio 5).
$ErrorActionPreference = 'Stop'

Import-AtlasModule -Name Atlas.Hardware
Set-AtlasInterruptAffinityLayout -LayoutName 'AMD X3D' -GpuCore 2 -UsbCore 3 -NicCore 4 -AudioCore 5
