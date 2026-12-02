@{
    Name        = 'Enable Auto Game Mode'
    Description = 'Turns on Game Mode automatically when you play a game, so Windows prioritises the game.'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    Registry    = @(
        @{ Path = 'HKCU\Software\Microsoft\GameBar'; Name = 'AutoGameModeEnabled'; Type = 'DWord'; Data = 1 }
    )
}
