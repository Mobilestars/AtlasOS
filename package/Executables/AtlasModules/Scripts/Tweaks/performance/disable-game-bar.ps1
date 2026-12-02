# Companion of disable-game-bar.psd1: applies FSOGameBar Disable unless Your choices
# selected AMD dual CCD, which needs Xbox Game Bar installed for AMD game detection.
$ErrorActionPreference = 'Stop'

if (Test-AtlasOption -Name 'cpu-amd-dual-ccd') {
    Write-AtlasLog -Message 'Left FSO and Game Bar enabled: dual CCD needs Game Bar for AMD V-Cache game detection.'
    return
}

Import-AtlasModule -Name Atlas.Toggles
Invoke-AtlasToggleMachineState -Name FSOGameBar -State Disable
Write-AtlasLog -Message 'Applied FSOGameBar Disable (fullscreen optimisations and Game Bar off).'
