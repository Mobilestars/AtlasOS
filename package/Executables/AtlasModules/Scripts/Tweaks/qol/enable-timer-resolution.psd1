@{
    Name        = 'Enable Timer Resolution at Logon'
    Description = 'Turns on the TimerResolution toggle so SetTimerResolution runs at every logon through the Force Timer Resolution scheduled task, matching a Startup-folder shortcut to SetTimerResolution.exe. Atlas keeps the tool under AtlasModules and uses that task instead of a shell:startup link.'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    Toggle      = @(
        @{ Name = 'TimerResolution'; State = 'Enable' }
    )
}
