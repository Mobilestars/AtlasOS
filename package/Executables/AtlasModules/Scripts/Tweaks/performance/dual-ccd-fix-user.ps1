# Companion of dual-ccd-fix-user.psd1; runs as the install user.
# Reinstalls Xbox Game Bar when Your choices selected AMD dual CCD and the overlay is missing.
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$ExpectedUserSid
)

$ErrorActionPreference = 'Stop'

$actualSid = [Security.Principal.WindowsIdentity]::GetCurrent().User.Value
$expected = try {
    (New-Object Security.Principal.SecurityIdentifier($ExpectedUserSid)).Value
}
catch {
    throw "The expected dual-CCD user SID '$ExpectedUserSid' is invalid."
}
if ($actualSid -cne $expected) {
    throw "Dual CCD Game Bar install expected SID '$expected' but is running as '$actualSid'."
}

$windowsRoot = [Environment]::GetFolderPath('Windows')
Import-Module -Name (Join-Path -Path $windowsRoot -ChildPath 'AtlasModules\Scripts\Modules\Atlas.Appx\Atlas.Appx.psd1') -ErrorAction Stop

Install-AtlasGameBar
Write-AtlasLog -Message 'Ensured Xbox Game Bar is installed for dual-CCD AMD game detection.'
