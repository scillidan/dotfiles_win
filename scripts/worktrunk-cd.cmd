@echo off
REM Worktrunk shell wrapper for cmd.exe / Clink
setlocal EnableExtensions DisableDelayedExpansion

set "WT_BIN=%SCOOP%\apps\worktrunk\current\wt.exe"

set "WT_TAG=%RANDOM%_%RANDOM%"
set "WT_CD=%TEMP%\wt_cd_%WT_TAG%.tmp"
set "WT_EXEC=%TEMP%\wt_exec_%WT_TAG%.tmp"
set "WT_LEGACY=%TEMP%\wt_legacy_%WT_TAG%.tmp"
type nul > "%WT_CD%"
type nul > "%WT_EXEC%"
type nul > "%WT_LEGACY%"

set "WORKTRUNK_DIRECTIVE_CD_FILE=%WT_CD%"
set "WORKTRUNK_DIRECTIVE_EXEC_FILE=%WT_EXEC%"
set "WORKTRUNK_DIRECTIVE_FILE=%WT_LEGACY%"

"%WT_BIN%" %*
set "WT_EXIT=%ERRORLEVEL%"

set "WT_TARGET="
for /f "usebackq delims=" %%A in ("%WT_CD%") do set "WT_TARGET=%%A"
if not defined WT_TARGET (
  for /f "usebackq tokens=2 delims='" %%A in ("%WT_LEGACY%") do set "WT_TARGET=%%A"
)
if defined WT_TARGET set "WT_TARGET=%WT_TARGET:/=\%"

for %%F in ("%WT_EXEC%") do if %%~zF GTR 0 echo [wt] exec directive ignored: %WT_EXEC%

del /q "%WT_CD%" "%WT_EXEC%" "%WT_LEGACY%" >nul 2>&1

if defined WT_TARGET (
  endlocal & cd /d "%WT_TARGET%" & exit /b %WT_EXIT%
) else (
  endlocal & exit /b %WT_EXIT%
)