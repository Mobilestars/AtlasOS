@{
    Name        = 'Install SetTimerResolution on System Drive'
    Description = 'Copies Atlas''s verified `AtlasModules\Tools\SetTimerResolution.exe` to the system drive root (typically `C:\SetTimerResolution.exe`), matching packs that place the tool there. The uploaded third-party binary is not used; Atlas keeps its patched build under AtlasModules for the TimerResolution task.'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    Script      = 'install-set-timer-resolution-root.ps1'
}
