# Companion of disable-dma-remapping.psd1: clears DmaRemappingCompatible on every
# service key that already defines it, matching Disable DMA Remapping.bat.
$ErrorActionPreference = 'Stop'

$servicesRoot = 'HKLM:\SYSTEM\CurrentControlSet\Services'
Get-ChildItem -Path $servicesRoot -Recurse -ErrorAction Stop |
    Where-Object {
        $null -ne (Get-ItemProperty -LiteralPath $_.PSPath -Name 'DmaRemappingCompatible' -ErrorAction SilentlyContinue)
    } |
    ForEach-Object {
        $keyPath = $_.PSPath
        try {
            Set-ItemProperty -LiteralPath $keyPath -Name 'DmaRemappingCompatible' -Type DWord -Value 0 -Force -ErrorAction Stop
        }
        catch {
            if ($_.FullyQualifiedErrorId -like '*UnauthorizedAccessException*' -or
                $_.Exception -is [System.UnauthorizedAccessException]) {
                Write-Warning "Skipping protected DMA remapping key '$keyPath': $($_.Exception.Message)"
            }
            else {
                throw
            }
        }
    }
