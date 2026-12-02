# Companion of synez-cpu-plan-6-core.psd1 and synez-cpu-plan-x3d.psd1:
# creates and activates the SYNEZ CPU Scheduler plan (core parking off)
# after set-power-settings so it wins over Synez Public Power for AMD
# 6-core and single-CCD X3D. Dual CCD keeps parking via dual-ccd-fix.
$ErrorActionPreference = 'Stop'

Import-AtlasModule -Name Atlas.Hardware
Enable-AtlasSynezCpuSchedulerPlan
Write-AtlasLog -Message 'Applied SYNEZ CPU Scheduler power plan for AMD (core parking off).'
