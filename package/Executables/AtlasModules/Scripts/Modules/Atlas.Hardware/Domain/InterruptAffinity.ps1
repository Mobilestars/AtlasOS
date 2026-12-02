# Atlas.Hardware domain: SYNEZ interrupt affinity layouts (GPU / USB / NIC / audio).
#
# Pins PCI Display, Net and USB devices plus HDAudBus audio to physical cores through
# Enum Affinity Policy (DevicePolicy = IrqPolicySpecifiedProcessors), then aligns
# NetAdapter RSS BaseProcessorNumber with the NIC core. Core 0 stays free for Windows.
# Layouts match the SYNEZ Interrupt Affinity 2026 Apply-*.cmd packs.

$script:IrqPolicySpecifiedProcessors = 4

function Get-AtlasInterruptAffinityMaskBytes {
    <#
    .SYNOPSIS
        Builds the 8-byte little-endian AssignmentSetOverride mask for one logical CPU.
    #>
    param(
        [Parameter(Mandatory = $true)]
        [ValidateRange(0, 63)]
        [int]$LogicalProcessor
    )

    $bytes = New-Object byte[] 8
    $byteIndex = [int][math]::Floor($LogicalProcessor / 8)
    $bit = $LogicalProcessor % 8
    $bytes[$byteIndex] = [byte](1 -shl $bit)
    return , $bytes
}

function Get-AtlasProcessorTopology {
    $processors = @(Get-CimInstance -ClassName Win32_Processor -Property Name, NumberOfCores, NumberOfLogicalProcessors -ErrorAction Stop)
    if ($processors.Count -eq 0) {
        throw 'No Win32_Processor instances were returned.'
    }
    $cores = [int]($processors | Measure-Object -Property NumberOfCores -Sum).Sum
    $threads = [int]($processors | Measure-Object -Property NumberOfLogicalProcessors -Sum).Sum
    return [pscustomobject]@{
        Name    = [string]$processors[0].Name.Trim()
        Cores   = $cores
        Threads = $threads
        Step    = $(if ($threads -gt $cores) { 2 } else { 1 })
    }
}

function Set-AtlasDeviceInterruptAffinity {
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$PnpDeviceId,

        [Parameter(Mandatory = $true)]
        [byte[]]$Mask
    )

    $affinityPath = 'SYSTEM\CurrentControlSet\Enum\{0}\Device Parameters\Interrupt Management\Affinity Policy' -f $PnpDeviceId
    $baseKey = [Microsoft.Win32.RegistryKey]::OpenBaseKey(
        [Microsoft.Win32.RegistryHive]::LocalMachine,
        [Microsoft.Win32.RegistryView]::Registry64
    )
    $key = $null
    try {
        $key = $baseKey.CreateSubKey($affinityPath)
        if ($null -eq $key) {
            throw "Could not open or create affinity key for '$PnpDeviceId'."
        }
        $key.SetValue('DevicePolicy', [int]$script:IrqPolicySpecifiedProcessors, [Microsoft.Win32.RegistryValueKind]::DWord)
        $key.SetValue('AssignmentSetOverride', [byte[]]$Mask, [Microsoft.Win32.RegistryValueKind]::Binary)
    }
    finally {
        if ($null -ne $key) { $key.Dispose() }
        $baseKey.Dispose()
    }
}

function Set-AtlasInterruptAffinityLayout {
    <#
    .SYNOPSIS
        Applies a SYNEZ interrupt affinity layout for the chosen CPU class.
    .DESCRIPTION
        Physical core numbers pin GPU (PCI Display), USB (PCI USB), network (PCI Net)
        and HDAudBus audio. When the PC has fewer cores than the layout needs, the
        call logs and returns without changing devices. Individual pin failures warn
        and continue. Network RSS BaseProcessorNumber is aligned to the NIC logical
        CPU when the NetAdapter cmdlets are available.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$LayoutName,

        [Parameter(Mandatory = $true)]
        [ValidateRange(0, 63)]
        [int]$GpuCore,

        [Parameter(Mandatory = $true)]
        [ValidateRange(0, 63)]
        [int]$UsbCore,

        [Parameter(Mandatory = $true)]
        [ValidateRange(0, 63)]
        [int]$NicCore,

        [Parameter(Mandatory = $true)]
        [ValidateRange(0, 63)]
        [int]$AudioCore
    )

    $topology = Get-AtlasProcessorTopology
    $highest = (@($GpuCore, $UsbCore, $NicCore, $AudioCore) | Measure-Object -Maximum).Maximum
    if ($highest -ge $topology.Cores) {
        Write-AtlasLog -Level Warning -Message (
            "Skipped interrupt affinity layout '$LayoutName': CPU '$($topology.Name)' has " +
            "$($topology.Cores) core(s) (0..$($topology.Cores - 1)) but the layout uses core $highest."
        )
        return
    }

    $gpuLogical = $GpuCore * $topology.Step
    $usbLogical = $UsbCore * $topology.Step
    $nicLogical = $NicCore * $topology.Step
    $audioLogical = $AudioCore * $topology.Step
    foreach ($logical in @($gpuLogical, $usbLogical, $nicLogical, $audioLogical)) {
        if ($logical -gt 63) {
            Write-AtlasLog -Level Warning -Message (
                "Skipped interrupt affinity layout '$LayoutName': logical processor $logical is beyond the 64-CPU mask."
            )
            return
        }
    }

    $masks = @{
        GPU   = Get-AtlasInterruptAffinityMaskBytes -LogicalProcessor $gpuLogical
        USB   = Get-AtlasInterruptAffinityMaskBytes -LogicalProcessor $usbLogical
        NIC   = Get-AtlasInterruptAffinityMaskBytes -LogicalProcessor $nicLogical
        AUDIO = Get-AtlasInterruptAffinityMaskBytes -LogicalProcessor $audioLogical
    }
    $cores = @{
        GPU   = $GpuCore
        USB   = $UsbCore
        NIC   = $NicCore
        AUDIO = $AudioCore
    }

    Write-AtlasLog -Message (
        "Applying interrupt affinity '$LayoutName' on '$($topology.Name)' " +
        "($($topology.Cores) cores / $($topology.Threads) threads): " +
        "GPU=$GpuCore USB=$UsbCore NIC=$NicCore AUDIO=$AudioCore."
    )

    $pinned = 0
    $failed = 0
    $devices = @(Get-CimInstance -ClassName Win32_PnPEntity -Property PNPDeviceID, PNPClass, Service, Name -ErrorAction Stop |
            Where-Object { [string]$_.PNPDeviceID -like 'PCI\*' })

    foreach ($device in $devices) {
        $id = [string]$device.PNPDeviceID
        $name = [string]$device.Name
        $class = [string]$device.PNPClass
        $service = [string]$device.Service
        $role = $null
        if ($class -ceq 'Display') { $role = 'GPU' }
        elseif ($class -ceq 'Net') { $role = 'NIC' }
        elseif ($class -ceq 'USB') { $role = 'USB' }
        elseif ($service -ceq 'HDAudBus') { $role = 'AUDIO' }
        else { continue }

        try {
            Set-AtlasDeviceInterruptAffinity -PnpDeviceId $id -Mask $masks[$role]
            $pinned++
            Write-AtlasLog -Message ("Pinned {0} to core {1}: {2}" -f $role, $cores[$role], $name)
        }
        catch {
            $failed++
            Write-AtlasLog -Level Warning -Message (
                "Could not pin $role device '$name' ($id): $($_.Exception.Message)"
            )
        }
    }

    try {
        $adapters = @(Get-NetAdapter -Physical -ErrorAction Stop | Where-Object { $_.Status -eq 'Up' })
        foreach ($adapter in $adapters) {
            try {
                Set-NetAdapterRss -Name $adapter.Name -BaseProcessorNumber $nicLogical -ErrorAction Stop
                Write-AtlasLog -Message ("Set RSS BaseProcessorNumber=$nicLogical on adapter '{0}'." -f $adapter.Name)
            }
            catch {
                Write-AtlasLog -Level Warning -Message (
                    "Could not set RSS on adapter '$($adapter.Name)': $($_.Exception.Message)"
                )
            }
        }
    }
    catch {
        Write-AtlasLog -Level Warning -Message "Could not enumerate physical network adapters for RSS: $($_.Exception.Message)"
    }

    Write-AtlasLog -Message "Interrupt affinity '$LayoutName' finished: $pinned pinned, $failed failed."
}
