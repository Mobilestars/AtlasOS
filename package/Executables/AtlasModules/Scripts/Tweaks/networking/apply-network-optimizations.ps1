# Companion of apply-network-optimizations.psd1: writes Nagle-related values on each
# Tcpip interface subkey. Community scripts often set these on the Interfaces parent
# key, which Windows ignores; per-interface GUIDs are the documented location.
$ErrorActionPreference = 'Stop'

$interfacesRoot = 'HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces'
if (-not (Test-Path -LiteralPath $interfacesRoot)) {
    return
}

$values = @{
    TcpAckFrequency = 1
    TCPNoDelay      = 1
    TcpDelAckTicks  = 0
}

Get-ChildItem -LiteralPath $interfacesRoot -ErrorAction Stop |
    ForEach-Object {
        $interfacePath = $_.PSPath
        foreach ($name in @($values.Keys)) {
            try {
                Set-ItemProperty -LiteralPath $interfacePath -Name $name -Type DWord -Value $values[$name] -Force -ErrorAction Stop
            }
            catch {
                if ($_.FullyQualifiedErrorId -like '*UnauthorizedAccessException*' -or
                    $_.Exception -is [System.UnauthorizedAccessException]) {
                    Write-Warning "Skipping protected TCP interface value '$interfacePath\$name': $($_.Exception.Message)"
                }
                else {
                    throw
                }
            }
        }
    }
