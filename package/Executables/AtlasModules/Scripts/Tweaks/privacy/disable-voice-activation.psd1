@{
    Name        = 'Disable Voice Activation'
    Description = 'Turns off voice activation for apps, so they can''t listen for their wake words in the background.'
    Registry    = @(
        @{ Path = 'HKCU\Software\Microsoft\Speech_OneCore\Settings\VoiceActivation\UserPreferenceForAllApps'; Name = 'AgentActivationEnabled'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKCU\Software\Microsoft\Speech_OneCore\Settings\VoiceActivation\UserPreferenceForAllApps'; Name = 'AgentActivationLastUsed'; Type = 'DWord'; Data = 0 }
    )
}
