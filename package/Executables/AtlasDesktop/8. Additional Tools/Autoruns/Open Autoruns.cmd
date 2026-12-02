@echo off
setlocal
set "TOOL_DIR=%~dp0"
rem PowerRun starts Autoruns as TrustedInstaller so startup entries that need
rem that identity can be changed without Access Denied errors.
start "" "%TOOL_DIR%PowerRun.exe" "%TOOL_DIR%Autoruns64.exe"
endlocal
