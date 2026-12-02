# Companion of interrupt-affinity-dual-ccd.psd1: SYNEZ dual-CCD interrupt affinity
# (7950X3D / 9950X3D style: GPU 8, USB 9, network 10, audio 11; CCD0 freer for games).
$ErrorActionPreference = 'Stop'

Import-AtlasModule -Name Atlas.Hardware
Set-AtlasInterruptAffinityLayout -LayoutName 'AMD dual CCD' -GpuCore 8 -UsbCore 9 -NicCore 10 -AudioCore 11
