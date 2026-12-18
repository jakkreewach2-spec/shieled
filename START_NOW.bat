@echo off
title Fixit Shieled Pro - Quick Start
cd /d "%~dp0"

if not exist "package.json" goto NO_EXTRACT

where node >nul 2>nul
if not errorlevel 1 goto NODE_OK

echo Installing Node.js LTS...
where winget >nul 2>nul
if errorlevel 1 goto NO_WINGET
winget install -e --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
set "PATH=%PATH%;C:\Program Files\nodejs;%LOCALAPPDATA%\Programs\nodejs"
where node >nul 2>nul
if errorlevel 1 goto RESTART_AFTER_NODE

:NODE_OK
if exist "node_modules" goto RUN_APP
echo Installing packages - first time only...
call npm install
if errorlevel 1 goto FAIL

:RUN_APP
echo Starting Fixit Shieled Pro...
call npm start
if errorlevel 1 goto FAIL
exit /b 0

:NO_EXTRACT
echo [ERROR] Please Extract All files from the ZIP first!
pause
exit /b 1

:NO_WINGET
echo [ERROR] Please install Node.js from https://nodejs.org first.
start https://nodejs.org
pause
exit /b 1

:RESTART_AFTER_NODE
echo Node.js installed. Please close this window and double-click START_NOW.bat again.
pause
exit /b 0

:FAIL
echo.
echo [ERROR] Could not start Fixit Shieled Pro. See the error message above.
pause
exit /b 1
