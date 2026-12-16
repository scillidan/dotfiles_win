@echo off
setlocal enabledelayedexpansion

set "ALIASES_DIR=%USERHOME%\Share\dotfiles\aliases"

for %%f in (
	"%ALIASES_DIR%\common.yaml"
	"%ALIASES_DIR%\windows.yaml"
	"%ALIASES_DIR%\windows-patch.yaml"
	"%ALIASES_DIR%\common-scripts.yaml"
	"%ALIASES_DIR%\fzf-scripts.yaml"
	"%ALIASES_DIR%\llm-scripts.yaml"
	"%ALIASES_DIR%\windows-scripts.yaml"
) do if exist "%%f" (
	for /f "tokens=1,2 delims=@" %%a in ('yq -o props "... comments = """"" --properties-separator="@" "%%f"') do (
		if "%%a" NEQ "" (
			set "m=%%b"
			set "m=!m:$USERHOME=%USERHOME%!"
			doskey %%a=!m! $*
		)
	)
)