@{
    Name        = 'Disable Cloud Push Notifications'
    Description = 'Stops Windows using the network for cloud application push notifications.'
    Registry    = @(
        @{ Path = 'HKLM\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications'; Name = 'NoCloudApplicationNotification'; Type = 'DWord'; Data = 1 }
    )
}
