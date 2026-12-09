: << 'WINDOWS'
@echo off
rem Runs a Living Brain hook script with bash. This file is read by both shells:
rem cmd.exe takes the first line as a label and runs this batch part; sh and bash take it as a
rem no-op heredoc and run the part after WINDOWS. Usage: run-hook.cmd <script-name>
rem Hook scripts have no extension, so Claude Code does not prepend "bash" to them on Windows.
setlocal
set "LB_SCRIPT=%~dp0%~1"
if exist "%ProgramFiles%\Git\bin\bash.exe" (
  "%ProgramFiles%\Git\bin\bash.exe" "%LB_SCRIPT%"
  exit /b
)
if exist "%ProgramFiles(x86)%\Git\bin\bash.exe" (
  "%ProgramFiles(x86)%\Git\bin\bash.exe" "%LB_SCRIPT%"
  exit /b
)
if exist "%LocalAppData%\Programs\Git\bin\bash.exe" (
  "%LocalAppData%\Programs\Git\bin\bash.exe" "%LB_SCRIPT%"
  exit /b
)
where bash >nul 2>nul
if %errorlevel% equ 0 (
  bash "%LB_SCRIPT%"
  exit /b
)
rem No bash found: stay silent rather than break the session.
exit /b 0
WINDOWS
exec bash "$(dirname "$0")/$1"
