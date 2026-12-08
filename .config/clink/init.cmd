@echo off

set "CLINK_DOTFILES=%~dp0"
set "CLINK_DOTFILES=%CLINK_DOTFILES:~0,-1%"
set "CLINK_INPUTRC=%CLINK_DOTFILES%"

if exist "%CLINK_DOTFILES%\env.cmd" call "%CLINK_DOTFILES%\env.cmd"
if exist "%CLINK_DOTFILES%\env_lib.cmd" call "%CLINK_DOTFILES%\env_lib.cmd"
if exist "%CLINK_DOTFILES%\env_opt.cmd" call "%CLINK_DOTFILES%\env_opt.cmd"
if exist "%CLINK_DOTFILES%\env_path.cmd" call "%CLINK_DOTFILES%\env_path.cmd"
if exist "%CLINK_DOTFILES%\alias.cmd" call "%CLINK_DOTFILES%\alias.cmd"

call "refrenv.bat"