@{
    Name        = 'Configure the Multimedia Class Scheduler Service'
    Description = 'Lets the Multimedia Class Scheduler Service give games, audio and video playback up to 90% of CPU time, reserving 10% for background tasks instead of 20%. It sets the Games MMCSS task for high CPU and GPU priority with low latency, and raises Audio, Pro Audio and Capture task priorities so audio threads are less likely to drop under load.'
    Registry    = @(
        # Reserve 10% (default: 20%) of CPU for non-multimedia background tasks, letting
        # MMCSS-registered threads (games, audio, media playback) use up to 90%.
        # 10 is the lowest value Windows honours; anything lower is clamped back to 20.
        # https://learn.microsoft.com/windows/win32/procthread/multimedia-class-scheduler-service#registry-settings
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile'; Name = 'SystemResponsiveness'; Type = 'DWord'; Data = 10 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile'; Name = 'AlwaysOn'; Type = 'DWord'; Data = 1 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile'; Name = 'NoLazyMode'; Type = 'DWord'; Data = 1 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games'; Name = 'Affinity'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games'; Name = 'Background Only'; Type = 'String'; Data = 'False' }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games'; Name = 'Clock Rate'; Type = 'DWord'; Data = 10000 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games'; Name = 'GPU Priority'; Type = 'DWord'; Data = 8 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games'; Name = 'Latency Sensitive'; Type = 'String'; Data = 'True' }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games'; Name = 'Priority'; Type = 'DWord'; Data = 6 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games'; Name = 'Scheduling Category'; Type = 'String'; Data = 'High' }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games'; Name = 'SFIO Priority'; Type = 'String'; Data = 'High' }
        # Audio / Pro Audio / Capture from community MMCSS audio-priority packs.
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio'; Name = 'Affinity'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio'; Name = 'Background Only'; Type = 'String'; Data = 'True' }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio'; Name = 'BackgroundPriority'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio'; Name = 'Clock Rate'; Type = 'DWord'; Data = 10000 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio'; Name = 'GPU Priority'; Type = 'DWord'; Data = 8 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio'; Name = 'Priority'; Type = 'DWord'; Data = 8 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio'; Name = 'Scheduling Category'; Type = 'String'; Data = 'High' }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Audio'; Name = 'SFIO Priority'; Type = 'String'; Data = 'High' }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Pro Audio'; Name = 'Affinity'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Pro Audio'; Name = 'Background Only'; Type = 'String'; Data = 'True' }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Pro Audio'; Name = 'Clock Rate'; Type = 'DWord'; Data = 10000 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Pro Audio'; Name = 'GPU Priority'; Type = 'DWord'; Data = 8 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Pro Audio'; Name = 'Priority'; Type = 'DWord'; Data = 1 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Pro Audio'; Name = 'Scheduling Category'; Type = 'String'; Data = 'High' }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Pro Audio'; Name = 'SFIO Priority'; Type = 'String'; Data = 'High' }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Capture'; Name = 'Affinity'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Capture'; Name = 'Background Only'; Type = 'String'; Data = 'True' }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Capture'; Name = 'BackgroundPriority'; Type = 'DWord'; Data = 0 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Capture'; Name = 'Clock Rate'; Type = 'DWord'; Data = 10000 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Capture'; Name = 'GPU Priority'; Type = 'DWord'; Data = 8 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Capture'; Name = 'Priority'; Type = 'DWord'; Data = 5 }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Capture'; Name = 'Scheduling Category'; Type = 'String'; Data = 'Medium' }
        @{ Path = 'HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Capture'; Name = 'SFIO Priority'; Type = 'String'; Data = 'Normal' }
    )
}
