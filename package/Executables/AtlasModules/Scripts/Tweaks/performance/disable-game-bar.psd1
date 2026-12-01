@{
    Name        = 'Disable FSO and Game Bar'
    Description = 'Turns off fullscreen optimisations, Xbox Game Bar and game recording through the FSOGameBar toggle, and records that choice so updates keep Game Bar removed. The install also removes the Xbox Game Bar and related Xbox AppX packages.'
    Toggle      = @(
        @{ Name = 'FSOGameBar'; State = 'Disable' }
    )
}
