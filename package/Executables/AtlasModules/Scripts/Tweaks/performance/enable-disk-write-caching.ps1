# Companion of enable-disk-write-caching.psd1: turns on "Enable write caching on the
# device" for every disk drive instance under Enum (UserWriteCacheSetting=1). Does not
# set CacheIsPowerProtected (that turns off write-cache buffer flushing and needs a UPS).
$ErrorActionPreference = 'Stop'

$diskClassGuid = '{4d36e967-e325-11ce-bfc1-08002be10318}'
$enumRoot = 'HKLM:\SYSTEM\CurrentControlSet\Enum'
$changed = 0

foreach ($bus in @(Get-ChildItem -LiteralPath $enumRoot -Directory -ErrorAction Stop)) {
    foreach ($device in @(Get-ChildItem -LiteralPath $bus.PSPath -Directory -ErrorAction SilentlyContinue)) {
        foreach ($instance in @(Get-ChildItem -LiteralPath $device.PSPath -Directory -ErrorAction SilentlyContinue)) {
            try {
                $class = (Get-ItemProperty -LiteralPath $instance.PSPath -Name 'ClassGUID' -ErrorAction Stop).ClassGUID
            }
            catch {
                continue
            }
            if ([string]$class -cne $diskClassGuid) {
                continue
            }

            $diskKey = Join-Path -Path $instance.PSPath -ChildPath 'Device Parameters\Disk'
            if (-not (Test-Path -LiteralPath $diskKey)) {
                New-Item -Path $diskKey -Force | Out-Null
            }
            Set-ItemProperty -LiteralPath $diskKey -Name 'UserWriteCacheSetting' `
                -Value 1 -Type DWord -Force
            $changed++
        }
    }
}

Write-AtlasLog -Message "Disk write caching enabled on $changed disk instance(s)."
