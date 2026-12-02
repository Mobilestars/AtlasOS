# Companion of x3d-checkup.psd1: port of the SYNEZ X3D Health Check for cpu-amd-x3d.
# Applies what Atlas can change during install; remaining FAIL/WARN items are written
# for Initialize-NewUser to show on first boot after install.
$ErrorActionPreference = 'Stop'

$windir = [Environment]::GetFolderPath('Windows')
$other = Join-Path -Path $windir -ChildPath 'AtlasModules\Other'
if (-not (Test-Path -LiteralPath $other -PathType Container)) {
    $null = New-Item -LiteralPath $other -ItemType Directory -Force
}

$reportPath = Join-Path -Path $other -ChildPath 'X3D-Health-Report.txt'
$pendingPath = Join-Path -Path $other -ChildPath 'X3D-Health-Pending.flag'
$minBiosYear = 2026
$synezPlanToken = 'SYNEZ'

$results = [System.Collections.Generic.List[object]]::new()
$fixes = [System.Collections.Generic.List[string]]::new()
$applied = [System.Collections.Generic.List[string]]::new()

function Add-X3DResult {
    param(
        [Parameter(Mandatory = $true)][ValidateSet('PASS', 'FAIL', 'WARN')][string]$Status,
        [Parameter(Mandatory = $true)][string]$Name,
        [Parameter(Mandatory = $true)][string]$Detail,
        [string]$Fix = ''
    )

    $results.Add([pscustomobject]@{ Status = $Status; Name = $Name; Detail = $Detail })
    if ($Fix) {
        $fixes.Add("$Name`: $Fix")
    }
}

function Test-X3DAmdChipsetInstalled {
    foreach ($root in @(
            'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall',
            'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall'
        )) {
        if (-not (Test-Path -LiteralPath $root)) {
            continue
        }
        foreach ($key in @(Get-ChildItem -LiteralPath $root -ErrorAction SilentlyContinue)) {
            try {
                $display = [string](Get-ItemProperty -LiteralPath $key.PSPath -Name DisplayName -ErrorAction SilentlyContinue).DisplayName
            }
            catch {
                continue
            }
            if ($display -and $display -like '*AMD Chipset*') {
                return $true
            }
        }
    }
    return $false
}

function Get-X3DCoreParkingDisabled {
    # CPMINCORES at 100% (0x64) means parking is disabled.
    $powerCfg = Join-Path -Path $windir -ChildPath 'System32\powercfg.exe'
    $output = & $powerCfg /qh SCHEME_CURRENT SUB_PROCESSOR 0cc5b647-c1df-4637-891a-dec35c318583 2>$null
    if ($LASTEXITCODE -ne 0) {
        return $null
    }
    foreach ($line in @($output)) {
        if ($line -match 'Current AC Power Setting Index:\s*0x([0-9a-fA-F]+)') {
            return ([Convert]::ToInt32($Matches[1], 16) -eq 0x64)
        }
    }
    return $null
}

function Set-X3DCoreParkingEnabled {
    $powerCfg = Join-Path -Path $windir -ChildPath 'System32\powercfg.exe'
    # 10% minimum cores restores normal parking so dual-CCD game affinity can work.
    & $powerCfg /SETACVALUEINDEX SCHEME_CURRENT SUB_PROCESSOR 0cc5b647-c1df-4637-891a-dec35c318583 10 | Out-Null
    & $powerCfg /SETDCVALUEINDEX SCHEME_CURRENT SUB_PROCESSOR 0cc5b647-c1df-4637-891a-dec35c318583 10 | Out-Null
    & $powerCfg /SETACTIVE SCHEME_CURRENT | Out-Null
}

# --- Gather ---
$cpu = ''
try {
    $cpu = [string](Get-CimInstance -ClassName Win32_Processor -Property Name -ErrorAction Stop).Name.Trim()
}
catch {
    Write-AtlasLog -Level Warning -Message "X3D checkup couldn't read the CPU name: $($_.Exception.Message)"
}

$board = ''
$biosVersion = ''
$biosDate = $null
try {
    $motherboard = Get-CimInstance -ClassName Win32_BaseBoard -Property Manufacturer, Product -ErrorAction Stop
    $bios = Get-CimInstance -ClassName Win32_BIOS -Property SMBIOSBIOSVersion, ReleaseDate -ErrorAction Stop
    $board = ('{0} {1}' -f $motherboard.Manufacturer, $motherboard.Product).Trim()
    $biosVersion = [string]$bios.SMBIOSBIOSVersion
    $biosDate = [datetime]$bios.ReleaseDate
}
catch {
    Write-AtlasLog -Level Warning -Message "X3D checkup couldn't read board/BIOS: $($_.Exception.Message)"
}

$ramSpeed = 0
$dimms = 0
$ramGb = 0
try {
    $modules = @(Get-CimInstance -ClassName Win32_PhysicalMemory -Property ConfiguredClockSpeed, Capacity -ErrorAction Stop)
    if ($modules.Count -gt 0) {
        $ramSpeed = [int]$modules[0].ConfiguredClockSpeed
        $dimms = $modules.Count
        $ramGb = [int][math]::Round((($modules | Measure-Object -Property Capacity -Sum).Sum / 1GB))
    }
}
catch {
    Write-AtlasLog -Level Warning -Message "X3D checkup couldn't read RAM: $($_.Exception.Message)"
}

$whea = 0
try {
    $whea = @(Get-WinEvent -FilterHashtable @{
            LogName      = 'System'
            ProviderName = 'Microsoft-Windows-WHEA-Logger'
            StartTime    = (Get-Date).AddDays(-7)
        } -ErrorAction SilentlyContinue).Count
}
catch {
    $whea = 0
}

$planName = ''
$planGuid = ''
try {
    $powerCfg = Join-Path -Path $windir -ChildPath 'System32\powercfg.exe'
    $active = & $powerCfg /getactivescheme
    if ($active -match 'GUID:\s*([0-9a-fA-F-]+)\s+\((.+)\)\s*$') {
        $planGuid = $Matches[1]
        $planName = $Matches[2].Trim()
    }
    elseif ($active -match '\((.+)\)') {
        $planName = $Matches[1].Trim()
    }
}
catch {
    Write-AtlasLog -Level Warning -Message "X3D checkup couldn't read the active power plan: $($_.Exception.Message)"
}

$dualCcd = $cpu -match '7900X3D|7950X3D|9900X3D|9950X3D'
$isX3d = $cpu -match 'X3D'
$parkingDisabled = Get-X3DCoreParkingDisabled

$hvci = $false
try {
    $hvciValue = Get-ItemProperty -LiteralPath `
        'HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity' `
        -Name Enabled -ErrorAction SilentlyContinue
    $hvci = $null -ne $hvciValue -and [int]$hvciValue.Enabled -eq 1
}
catch {
    $hvci = $false
}

$chipset = Test-X3DAmdChipsetInstalled
$vbsAlreadyOffPath = (Test-AtlasOption -Name 'defender-disable') -or (Test-AtlasOption -Name 'disable-core-isolation')
$powerSavingChosen = [bool](Test-AtlasOption -Name 'disable-power-saving')

# --- Checks / auto-fix ---

if (-not $isX3d) {
    Write-AtlasLog -Message "X3D checkup note: CPU '$cpu' is not an X3D name; checks that still apply continue."
}

# 1. EXPO
if ($ramSpeed -le 5200) {
    Add-X3DResult -Status FAIL -Name 'EXPO' `
        -Detail "RAM running at $ramSpeed MT/s. That is stock JEDEC speed." `
        -Fix 'Turn on EXPO/DOCP/XMP in BIOS so RAM runs at its rated speed.'
}
else {
    Add-X3DResult -Status PASS -Name 'EXPO' -Detail "RAM running at $ramSpeed MT/s."
}

# 2. UCLK ratio risk
if ($ramSpeed -gt 6400) {
    Add-X3DResult -Status WARN -Name 'UCLK RATIO' `
        -Detail "$ramSpeed MT/s is high enough that most boards drop UCLK to 1:2." `
        -Fix 'Confirm UCLK = MEMCLK in ZenTimings, or drop to 6000-6400 MT/s.'
}
elseif ($ramSpeed -gt 5200) {
    Add-X3DResult -Status PASS -Name 'UCLK RATIO' -Detail "$ramSpeed MT/s should run 1:1. Confirm in ZenTimings."
}

# 3. Stick count
if ($dimms -ge 4) {
    Add-X3DResult -Status WARN -Name 'RAM STICKS' `
        -Detail "$dimms sticks. 4 sticks on AM5 usually forces lower speeds and looser timings." `
        -Fix 'Use 2 sticks if you can for higher EXPO speeds and tighter timings.'
}
elseif ($dimms -gt 0) {
    Add-X3DResult -Status PASS -Name 'RAM STICKS' -Detail "$dimms sticks."
}

# 4. BIOS version
if ($null -ne $biosDate) {
    $biosYear = $biosDate.Year
    $biosStamp = $biosDate.ToString('yyyy-MM-dd')
    if ($biosYear -lt $minBiosYear) {
        Add-X3DResult -Status WARN -Name 'BIOS VERSION' `
            -Detail "BIOS from $biosStamp." `
            -Fix "Update the motherboard BIOS to a $minBiosYear or newer release recommended for your board."
    }
    else {
        Add-X3DResult -Status PASS -Name 'BIOS VERSION' -Detail "BIOS from $biosStamp."
    }
}

# 5. Chipset
if ($chipset) {
    Add-X3DResult -Status PASS -Name 'CHIPSET DRIVER' -Detail 'AMD chipset software installed.'
}
else {
    Add-X3DResult -Status FAIL -Name 'CHIPSET DRIVER' `
        -Detail 'AMD chipset software not found. You are on generic Windows drivers.' `
        -Fix 'Install the AMD chipset drivers from your motherboard vendor or AMD.'
}

# 6. Stability
if ($whea -gt 0) {
    Add-X3DResult -Status FAIL -Name 'STABILITY' `
        -Detail "$whea WHEA hardware errors in the last 7 days." `
        -Fix 'Something is unstable. Usually FCLK too high or Curve Optimizer too aggressive; stress-test after BIOS changes.'
}
else {
    Add-X3DResult -Status PASS -Name 'STABILITY' -Detail '0 WHEA hardware errors in the last 7 days.'
}

# 7. Memory Integrity
if ($hvci) {
    if ($vbsAlreadyOffPath) {
        # disable-core-isolation / defender-disable turn this off in the scripts category
        # or Choices path; don't nag when Atlas is already doing that work.
        Add-X3DResult -Status PASS -Name 'MEMORY INTEGRITY' `
            -Detail 'On during the check; Atlas is turning Core Isolation / VBS off from Your choices.'
        $applied.Add('Memory Integrity left to Atlas VBS disable path')
    }
    else {
        Add-X3DResult -Status WARN -Name 'MEMORY INTEGRITY' `
            -Detail 'Memory Integrity is on. It costs gaming performance.' `
            -Fix 'Windows Security → Device security → Core isolation, or tick Turn off virtualisation-based security (VBS) / decline Windows Security on the next Atlas install.'
    }
}
else {
    Add-X3DResult -Status PASS -Name 'MEMORY INTEGRITY' -Detail 'Off.'
}

# 8. Power plan
$onSynez = $planName -and ($planName -like "*$synezPlanToken*")
$onPowerSaver = $planGuid -ceq 'a1841308-3541-4fab-bc81-f71556f20b4a'
if ($onSynez) {
    Add-X3DResult -Status PASS -Name 'POWER PLAN' -Detail "$planName is active."
}
elseif ($powerSavingChosen) {
    try {
        Import-AtlasModule -Name Atlas.Hardware
        Set-AtlasPowerSavingState -Mode Atlas -Silent
        $applied.Add('Applied Synez Public Power plan (Turn off power saving)')
        Add-X3DResult -Status PASS -Name 'POWER PLAN' -Detail 'Synez Public Power plan applied from Turn off power saving.'
    }
    catch {
        Add-X3DResult -Status FAIL -Name 'POWER PLAN' `
            -Detail "Could not apply the Synez plan: $($_.Exception.Message)" `
            -Fix 'Open AtlasDesktop → Power Saving → Disable, or re-run the install with Turn off power saving.'
    }
}
elseif ($onPowerSaver) {
    Add-X3DResult -Status FAIL -Name 'POWER PLAN' `
        -Detail 'You are on Power Saver.' `
        -Fix 'Choose Turn off power saving in Your choices (Synez Public Power) or switch to a high-performance plan.'
}
else {
    $label = if ($planName) { $planName } else { 'an unknown plan' }
    Add-X3DResult -Status WARN -Name 'POWER PLAN' `
        -Detail "You are on $label." `
        -Fix 'Choose Turn off power saving in Your choices to use the Synez Public Power plan Atlas bundles.'
}

# 9. Core parking - dual CCD only
if ($dualCcd) {
    if ($true -eq $parkingDisabled) {
        try {
            Set-X3DCoreParkingEnabled
            $applied.Add('Enabled core parking on the active power plan (dual CCD)')
            Add-X3DResult -Status PASS -Name 'CORE PARKING' `
                -Detail 'Was disabled; Atlas enabled parking so games can stay on the V-Cache CCD.'
        }
        catch {
            Add-X3DResult -Status FAIL -Name 'CORE PARKING' `
                -Detail "Core parking is disabled and Atlas couldn't enable it: $($_.Exception.Message)" `
                -Fix 'Use a plan with core parking enabled (CPMINCORES below 100%).'
        }
    }
    elseif ($false -eq $parkingDisabled) {
        Add-X3DResult -Status PASS -Name 'CORE PARKING' -Detail 'Enabled. Games can be kept on the V-Cache CCD.'
    }

    $vCache = $false
    try {
        $drivers = & driverquery 2>$null
        if ($drivers -match '3dv|vcache') {
            $vCache = $true
        }
    }
    catch {
        $vCache = $false
    }
    if (-not $vCache) {
        try {
            $services = & sc.exe query state= all 2>$null
            if ($services -match 'V-Cache') {
                $vCache = $true
            }
        }
        catch {
            $vCache = $false
        }
    }
    if ($vCache) {
        Add-X3DResult -Status PASS -Name 'V-CACHE DRIVER' -Detail '3D V-Cache Performance Optimizer found.'
    }
    else {
        Add-X3DResult -Status FAIL -Name 'V-CACHE DRIVER' `
            -Detail '3D V-Cache Performance Optimizer not found.' `
            -Fix 'Install the AMD chipset package that includes the 3D V-Cache Performance Optimizer.'
    }

    $gameBar = $false
    try {
        $gameBar = @(Get-AppxPackage -Name 'Microsoft.XboxGamingOverlay' -AllUsers -ErrorAction SilentlyContinue).Count -gt 0
    }
    catch {
        try {
            $gameBar = @(Get-AppxPackage -Name 'Microsoft.XboxGamingOverlay' -ErrorAction SilentlyContinue).Count -gt 0
        }
        catch {
            $gameBar = $false
        }
    }
    if ($gameBar) {
        Add-X3DResult -Status PASS -Name 'XBOX GAME BAR' -Detail 'Installed. Games can be detected.'
    }
    else {
        # Atlas removes Game Bar by default; do not reinstall it silently.
        Add-X3DResult -Status FAIL -Name 'XBOX GAME BAR' `
            -Detail 'Removed. AMD cannot detect your games for dual-CCD preferential scheduling.' `
            -Fix 'Reinstall Xbox Game Bar from Microsoft Store if you want AMD game detection on dual CCD.'
    }

    # Game Mode is HKCU; qol/enable-auto-game-mode applies it for the installing user.
    # Don't fail the machine pass for a value that user hive pass still owns.
    Add-X3DResult -Status PASS -Name 'GAME MODE' `
        -Detail 'Atlas enables Auto Game Mode for every install (installing-user hive).'
    $applied.Add('Game Mode left to enable-auto-game-mode')
}

# --- Write report / pending first-boot notice ---
$passed = @($results | Where-Object Status -eq 'PASS').Count
$total = $results.Count
$pct = if ($total -gt 0) { [int](($passed * 100) / $total) } else { 100 }

$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add('Atlas X3D Health Check')
$lines.Add((Get-Date).ToString('yyyy-MM-dd HH:mm:ss'))
$lines.Add('')
$lines.Add("CPU:   $cpu")
$lines.Add("Board: $board")
if ($null -ne $biosDate) {
    $lines.Add("BIOS:  $biosVersion - $($biosDate.ToString('yyyy-MM-dd'))")
}
$lines.Add("RAM:   ${ramGb}GB, $dimms sticks, running $ramSpeed MT/s")
$lines.Add("Plan:  $planName")
$lines.Add($(if ($dualCcd) { 'TYPE:  Dual CCD X3D' } else { 'TYPE:  Single CCD X3D' }))
$lines.Add('')
$lines.Add('----------------------------------------')
$lines.Add('')
foreach ($item in $results) {
    $lines.Add("[ $($item.Status) ]  $($item.Name)")
    $lines.Add("         $($item.Detail)")
    $lines.Add('')
}
$lines.Add('========================================')
$lines.Add("SCORE: $passed / $total  ($pct%)")
$lines.Add('========================================')
if ($applied.Count -gt 0) {
    $lines.Add('')
    $lines.Add('APPLIED DURING INSTALL')
    $lines.Add('----------------------------------------')
    foreach ($line in $applied) {
        $lines.Add("  - $line")
    }
}
if ($fixes.Count -gt 0) {
    $lines.Add('')
    $lines.Add('YOUR FIX LIST')
    $lines.Add('----------------------------------------')
    for ($i = 0; $i -lt $fixes.Count; $i++) {
        $lines.Add("  $($i + 1). $($fixes[$i])")
    }
}

[IO.File]::WriteAllLines($reportPath, $lines)
Write-AtlasLog -Message "X3D checkup wrote $reportPath (score $passed/$total)."

if ($fixes.Count -gt 0) {
    [IO.File]::WriteAllText($pendingPath, $reportPath)
    Write-AtlasLog -Message "X3D checkup left $pendingPath for the first-boot notice ($($fixes.Count) item(s))."
}
else {
    if (Test-Path -LiteralPath $pendingPath -PathType Leaf) {
        Remove-Item -LiteralPath $pendingPath -Force -ErrorAction SilentlyContinue
    }
    Write-AtlasLog -Message 'X3D checkup: nothing left for the first-boot fix list.'
}
