@echo off
if not defined USERHOME (
    echo boot: USERHOME missing >&2
    exit /b 1
)
REM CONFIG is inherited from alacritty.cmd; default it so boot works on its own.
if not defined CONFIG set "CONFIG=%USERHOME%\Share\dotfiles\.config\alacritty\alacritty.toml"
if not exist "%CONFIG%" (
    echo boot: missing %CONFIG% >&2
    exit /b 1
)
call alacritty-theme --config-file "%CONFIG%" --working-directory "%USERHOME%\Downloads" %ALC_ARGS% --command cmd.exe /K "%~dp0alacritty-shell.cmd"
exit /b %ERRORLEVEL%
