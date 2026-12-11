@echo off
REM https://github.com/narnaud/clink-terminal/blob/main/bin/y.cmd
REM yazi-themes.sh is on PATH (Share/dotfiles/scripts/themes).
setlocal
set tmpfile=%TEMP%\yazi-cwd.%random%

call bash yazi-themes.sh %* --cwd-file="%tmpfile%"

if not exist "%tmpfile%" exit /b 0
set /p cwd=<"%tmpfile%"
if not "%cwd%"=="" (
    cd /d "%cwd%"
)
del "%tmpfile%"
