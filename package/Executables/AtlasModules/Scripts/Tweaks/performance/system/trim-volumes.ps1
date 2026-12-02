# Companion of trim-volumes.psd1: runs a one-shot ReTrim on fixed volumes that have a
# drive letter. DisableDeleteNotify is cleared by the tweak's Run entries so TRIM stays on.
$ErrorActionPreference = 'Stop'

Import-Module -Name Storage -ErrorAction Stop

$volumes = @(Get-Volume -ErrorAction Stop |
        Where-Object {
            $_.DriveType -eq 'Fixed' -and
                -not [string]::IsNullOrWhiteSpace([string]$_.DriveLetter)
        })

foreach ($volume in $volumes) {
    $letter = [string]$volume.DriveLetter
    try {
        Optimize-Volume -DriveLetter $letter -ReTrim -ErrorAction Stop
        Write-AtlasLog -Message "ReTrim completed on volume ${letter}:"
    }
    catch {
        Write-AtlasLog -Level Warning -ErrorRecord $_ -Message (
            "ReTrim skipped on volume ${letter}: $($_.Exception.Message)")
    }
}
