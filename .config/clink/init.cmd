@echo off

set "CLINK_DOTFILES=%~dp0"
set "CLINK_DOTFILES=%CLINK_DOTFILES:~0,-1%"
if not defined HOME set "HOME=%USERPROFILE%"

set "CLINK_INPUTRC=%CLINK_DOTFILES%"

if exist "%CLINK_DOTFILES%\env.cmd" (
	call "%CLINK_DOTFILES%\env.cmd"
)
if exist "%CLINK_DOTFILES%\env_lib.cmd" (
	call "%CLINK_DOTFILES%\env_lib.cmd"
)
if exist "%CLINK_DOTFILES%\env_opt.cmd" (
	call "%CLINK_DOTFILES%\env_opt.cmd"
)
if exist "%CLINK_DOTFILES%\env_path.cmd" (
	call "%CLINK_DOTFILES%\env_path.cmd"
)
if exist "%CLINK_DOTFILES%\alias.cmd" (
	call "%CLINK_DOTFILES%\alias.cmd"
)

set "CLINK_EXE="
for /f "delims=" %%f in ('where clink 2^>nul') do (
	set "CLINK_EXE=%%f"
	goto :found_clink
)
:found_clink

"%CLINK_EXE%" inject --quiet --profile "%CLINK_DOTFILES%"

call "refrenv"
