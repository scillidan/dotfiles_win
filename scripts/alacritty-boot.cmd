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
REM Theme switching lives in Share/dotfiles/scripts/lib/themes.py.
for /f "usebackq delims=" %%t in (`python "%USERHOME%\Share\dotfiles\scripts\themes\theme.py" alacritty 2^>nul`) do set "THEME=%%t"
if not defined THEME (
    echo boot: no theme from scripts/lib/themes.py >&2
    exit /b 1
)
set "THEME=%THEME:\=/%"

alacritty.exe --config-file "%CONFIG%" --option=general.import=['%THEME%'] --working-directory "%USERHOME%\Downloads" %ALC_ARGS% --command cmd.exe /K "%~dp0alacritty-shell.cmd"
exit /b %ERRORLEVEL%
