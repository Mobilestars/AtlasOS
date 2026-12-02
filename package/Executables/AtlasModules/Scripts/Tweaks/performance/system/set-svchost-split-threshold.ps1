# Companion of set-svchost-split-threshold.psd1: applies SvcHostSplitThresholdInKB
# only when Your choices names a listed RAM size. svchost-ram-skip and any other
# amount leave the value unchanged. RAM is never detected automatically.
$ErrorActionPreference = 'Stop'

# Each dword is RAM_GB * 1024 * 1024 (total RAM in KB), matching the community
# *GB RAM.reg pack (4GB through 128GB).
$thresholds = [ordered]@{
    'svchost-ram-4gb'   = 0x400000
    'svchost-ram-6gb'   = 0x600000
    'svchost-ram-8gb'   = 0x800000
    'svchost-ram-12gb'  = 0xC00000
    'svchost-ram-16gb'  = 0x1000000
    'svchost-ram-24gb'  = 0x1800000
    'svchost-ram-32gb'  = 0x2000000
    'svchost-ram-48gb'  = 0x3000000
    'svchost-ram-64gb'  = 0x4000000
    'svchost-ram-96gb'  = 0x6000000
    'svchost-ram-128gb' = 0x8000000
}

$chosen = $null
$value = $null
foreach ($entry in $thresholds.GetEnumerator()) {
    if (Test-AtlasOption -Name $entry.Key) {
        $chosen = $entry.Key
        $value = [int]$entry.Value
        break
    }
}

if ($null -eq $chosen) {
    Write-AtlasLog -Message 'SvcHostSplitThresholdInKB left at the Windows default (svchost-ram-skip or no listed RAM size chosen).'
    return
}

Set-ItemProperty -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Control' `
    -Name 'SvcHostSplitThresholdInKB' -Type DWord -Value $value -Force
Write-AtlasLog -Message "Set SvcHostSplitThresholdInKB to $value for $chosen."
