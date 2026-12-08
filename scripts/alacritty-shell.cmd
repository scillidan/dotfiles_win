@echo off
call "%USERHOME%\Share\dotfiles_win\.config\clink\init.cmd"
if not defined ALC_CMD goto :nocmd
cmd /C "%ALC_CMD%"
:nocmd
set "ALC_CMD="