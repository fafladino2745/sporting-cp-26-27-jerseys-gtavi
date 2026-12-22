@echo off
setlocal
title Sporting CP 26/27 Jerseys v1.0 - Setup

if not exist "%~dp0Setup.ps1" (
    echo [ERROR] Setup.ps1 was not found next to Setup.cmd.
    echo Please extract the entire ZIP archive before running Setup.cmd.
    pause
    exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Setup.ps1"
set "EXITCODE=%ERRORLEVEL%"
if not "%EXITCODE%"=="0" (
    echo.
    echo Setup exited with code %EXITCODE%.
)
pause
exit /b %EXITCODE%
