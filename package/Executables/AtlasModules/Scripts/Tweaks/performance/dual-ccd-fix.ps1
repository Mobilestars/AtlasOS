# Companion of dual-ccd-fix.psd1: imports the bundled Synez dual-CCD Balanced
# power plan after set-power-settings so it wins over Windows Balanced or Synez
# Public Power when Your choices selected AMD dual CCD.
$ErrorActionPreference = 'Stop'

Import-AtlasModule -Name Atlas.Hardware
Enable-AtlasDualCcdBalancedPowerScheme
Write-AtlasLog -Message 'Applied dual-CCD Balanced power plan for AMD V-Cache game affinity.'
