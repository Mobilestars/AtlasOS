# Companion of interrupt-affinity-6-core.psd1: SYNEZ 6-core interrupt affinity
# (7600X / 9600X / 5600X style). Network and audio share core 4.
$ErrorActionPreference = 'Stop'

Import-AtlasModule -Name Atlas.Hardware
Set-AtlasInterruptAffinityLayout -LayoutName 'AMD 6 cores' -GpuCore 2 -UsbCore 3 -NicCore 4 -AudioCore 4
