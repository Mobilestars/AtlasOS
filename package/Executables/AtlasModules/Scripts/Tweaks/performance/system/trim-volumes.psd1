@{
    Name        = 'Trim Volumes'
    Description = 'Ensures NTFS TRIM/UNMAP is enabled (`DisableDeleteNotify=0`) and runs a one-shot ReTrim on fixed volumes with a drive letter. Automatic Maintenance still handles ongoing optimisation.'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    # https://learn.microsoft.com/windows-server/administration/windows-commands/fsutil-behavior
    Run         = @(
        @{ Exe = '{windir}\System32\fsutil.exe'; Args = @('behavior', 'set', 'DisableDeleteNotify', '0') }
    )
    Script      = 'trim-volumes.ps1'
}
