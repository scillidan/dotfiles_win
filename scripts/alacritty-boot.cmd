@echo off
if not defined CONFIG (
    echo boot: CONFIG missing >&2
    exit /b 1
)
if not defined USERHOME (
    echo boot: USERHOME missing >&2
    exit /b 1
)
call alacritty-theme --config-file "%CONFIG%" --working-directory "%USERHOME%\Downloads" %ALC_ARGS% --command cmd.exe /K "%~dp0alacritty-shell.cmd"
exit /b %ERRORLEVEL%