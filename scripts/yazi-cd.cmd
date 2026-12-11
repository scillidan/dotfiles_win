@echo off
REM https://github.com/narnaud/clink-terminal/blob/main/bin/y.cmd
REM Theme switching lives in Share/dotfiles/scripts/themes/yazi-themes.sh.
setlocal
set tmpfile=%TEMP%\yazi-cwd.%random%

call bash "%USERHOME%/Share/dotfiles/scripts/themes/yazi-themes.sh" %* --cwd-file="%tmpfile%"

if not exist "%tmpfile%" exit /b 0
set /p cwd=<"%tmpfile%"
if not "%cwd%"=="" (
    cd /d "%cwd%"
)
del "%tmpfile%"
