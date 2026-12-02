# Companion of intel-prefer-p-cores.psd1: prefers Intel P-cores on the
# active power plan after set-power-settings when Your choices selected Intel.
# Matches the intent of 2-Intel-Hybrid-Prefer-P-Cores.cmd (Prefer performant).
$ErrorActionPreference = 'Stop'

Import-AtlasModule -Name Atlas.Hardware
Set-AtlasIntelPreferPCores
Write-AtlasLog -Message 'Applied Intel hybrid Prefer P-cores scheduling.'
