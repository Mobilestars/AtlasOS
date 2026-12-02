@echo off
call "%__APPDIR__%..\AtlasModules\Scripts\Entry\Invoke-AtlasToggleLauncher.cmd" Win32PrioritySeparation ForegroundBoost "%~f0" %*
