# Companion of disable-core-isolation.psd1.
# Also runs the same work when Windows Security was declined (defender-disable), so the
# security-risk path turns Core Isolation off even if the optional VBS check box is clear.
$ErrorActionPreference = 'Stop'

$disableCoreIsolation = [bool](Test-AtlasOption -Name 'disable-core-isolation')
$declineWindowsSecurity = [bool](Test-AtlasOption -Name 'defender-disable')
if (-not $disableCoreIsolation -and -not $declineWindowsSecurity) {
    return
}

# On an update, a choice made since with the Core Isolation (VBS) launchers stays, as
# every recorded toggle does: Defaults has already replayed it.
if ((Get-AtlasContext).IsUpgrade) {
    Import-AtlasModule -Name Atlas.Toggles
    $record = Get-AtlasToggleState -Name VbsState
    if ($null -ne $record -and $null -ne $record.State) {
        Write-AtlasLog -Message "Keeping the recorded VbsState choice (state $($record.State)) instead of disabling VBS."
        return
    }
}
Import-AtlasModule -Name Atlas.Security
Set-AtlasVbsConfiguration -State Disable -SkipWhenPolicyConflicts
