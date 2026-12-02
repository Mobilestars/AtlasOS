@{
    Name        = 'Disable Customer Experience Improvement Program'
    Description = 'Turns off the Customer Experience Improvement Program for Windows, App-V and Visual Studio SQM, which send usage data to Microsoft.'
    Registry    = @(
        @{ Path = 'HKLM\SOFTWARE\Policies\Microsoft\AppV\CEIP'; Name = 'CEIPEnable'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKLM\SOFTWARE\Policies\Microsoft\SQMClient'; Name = 'CEIPEnable'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKLM\SOFTWARE\Policies\Microsoft\SQMClient\Windows'; Name = 'CEIPEnable'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\SQMClient\Windows'; Name = 'CEIPEnable'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKLM\SOFTWARE\Wow6432Node\Microsoft\VSCommon\15.0\SQM'; Name = 'OptIn'; Type = 'DWord'; Data = 0; Arch = 'X64' }
    )
}
