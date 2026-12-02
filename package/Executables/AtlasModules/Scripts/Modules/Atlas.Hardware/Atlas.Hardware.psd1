@{
    RootModule        = 'Atlas.Hardware.psm1'
    ModuleVersion     = '1.0.0'
    GUID              = 'b6d41f8e-2c7a-4e59-9a3b-5f0d8c2e7b14'
    Author            = 'AtlasOS'
    Description       = 'Atlas hardware configuration: the bundled Synez Public Power plan with rollback to the prior plan, the dual-CCD Balanced plan, the SYNEZ CPU Scheduler plan, Intel Prefer P-cores scheduling, interrupt affinity layouts, device power saving, and Plug and Play device enable/disable by friendly name.'
    PowerShellVersion = '5.1'
    FunctionsToExport = @(
        'Set-AtlasPowerSavingState'
        'Enable-AtlasBalancedPowerScheme'
        'Enable-AtlasDualCcdBalancedPowerScheme'
        'Enable-AtlasSynezCpuSchedulerPlan'
        'Set-AtlasIntelPreferPCores'
        'Set-AtlasDevicePowerSaving'
        'Set-AtlasDeviceState'
        'Set-AtlasInterruptAffinityLayout'
    )
    CmdletsToExport   = @()
    VariablesToExport = @()
    AliasesToExport   = @()
}
