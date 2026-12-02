@{
    Name        = 'Disable Windows Consumer Features'
    Description = 'Turns off Microsoft consumer experiences and cloud consumer account state content through CloudContent policy. Enterprise and Education editions enforce these; other editions still rely on Content Delivery Manager values for suggested apps and tips.'
    OnUpgrade   = 'Once'
    Since       = '0.6.2'
    Registry    = @(
        # https://learn.microsoft.com/windows/client-management/mdm/policy-csp-experience#allowwindowsconsumerfeatures
        @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableWindowsConsumerFeatures'; Type = 'DWord'; Data = 1 }
        # https://learn.microsoft.com/windows/client-management/mdm/policy-csp-experience#disableconsumeraccountstatecontent
        @{ Path = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableConsumerAccountStateContent'; Type = 'DWord'; Data = 1 }
    )
}
