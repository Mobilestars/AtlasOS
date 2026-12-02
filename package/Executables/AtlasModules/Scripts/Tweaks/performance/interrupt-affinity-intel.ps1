# Companion of interrupt-affinity-intel.psd1: SYNEZ Intel 12th-14th gen interrupt
# affinity (P-cores first: GPU 2, USB 3, network 4, audio 5).
$ErrorActionPreference = 'Stop'

Import-AtlasModule -Name Atlas.Hardware
Set-AtlasInterruptAffinityLayout -LayoutName 'Intel' -GpuCore 2 -UsbCore 3 -NicCore 4 -AudioCore 5
