@echo off

REM (Experimental: Portable environment)
REM Add the following into System variables
rem USERHOME=<user_home>
REM This is my notes; however, do not use variables in the values, but rather use the full path.

REM Add the following into System's PATH and ensure them on the top.
REM Visual Studio, MSBuild, tar, find, sort ... possibly to be affected.
rem %SCOOP%\apps\git\current\usr\bin
rem %SCOOP%\shims

REM Add the following into User variables
rem SCOOP=%USERHOME%/Scoop
rem SCOOP_GLOBAL=%USERHOME%/Scoop-Global
rem CARGO_TARGET_DIR=%USERHOME%/.cache/cargo
rem GOPATH=%USERHOME%/.local/go
rem PIPX_HOME=%USERHOME%/.pipx
rem PIPX_BIN_DIR=%USERHOME%/.local/bin/pipx
rem QUTE_DOWNLOAD_DIR=%USERHOME%/Downloads
REM For personal use
rem "DEVDOCS_DOCS_DIR=%USERHOME%/.local/share/devdocs"
rem "DOCSET_DIR=%USERHOME%/.local/share/docset"
rem "STARDICT_DATA_DIR=%USERHOME%/.local/share/stardict"

REM Add the following into User's PATH
rem %USERHOME%/.local/bin
rem %CARGO_HOME%/bin
rem %GOPATH%/bin
rem %PIPX_BIN_DIR%

REM Personal User's PATH
rem %USERHOME%/Share/scripts/scriptscontext

REM Finally, reset/reinstall pkgs
REM bash %USERHOME%/Share/scripts/scripts/win/scoop-audit.sh

set "EDITOR=nvim"
set "VISUAL=nvim"
set "GIT_EDITOR=nvim"
rem set "BROWSER=qutebrowser"

REM Sys
set "TEMP=%USERHOME%\.temp"
set "TMP=%USERHOME%\.temp"
set "CHANGE_LOG_NAME=User"
set "SYS_ARCH=64"

REM CUDA
set "NVCC_FLAGS=-allow-unsupported-compiler"
rem set "LD_LIBRARY_PATH=TensorRT\8.5.1.7\lib"
set "_use_new_zipfile_serialization=False"