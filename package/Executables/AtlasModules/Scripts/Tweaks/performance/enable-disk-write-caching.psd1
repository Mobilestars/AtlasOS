@{
    Name        = 'Enable Disk Write Caching'
    Description = 'Turns on write caching for disk devices that expose the Device Manager Policies setting (`UserWriteCacheSetting=1`). Does not turn off write-cache buffer flushing (`CacheIsPowerProtected`), which needs a UPS. A reboot may be needed before the policy applies.'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    Script      = 'enable-disk-write-caching.ps1'
}
