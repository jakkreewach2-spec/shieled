@echo off
title Fixit Shieled Pro - 1-Click Installer
cd /d "%~dp0"

echo ========================================================
echo   Fixit Shieled Pro - Auto Installer
echo ========================================================
echo.

if not exist "package.json" goto NO_EXTRACT

where node >nul 2>nul
if not errorlevel 1 goto NODE_OK

echo [1/3] Node.js not found. Installing Node.js LTS automatically...
where winget >nul 2>nul
if errorlevel 1 goto NO_WINGET

winget install -e --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
set "PATH=%PATH%;C:\Program Files\nodejs;%LOCALAPPDATA%\Programs\nodejs"
where node >nul 2>nul
if errorlevel 1 goto RESTART_AFTER_NODE

:NODE_OK
echo [1/3] Node.js is ready.
node -v

if exist "node_modules" goto SKIP_NPM
echo.
echo [2/3] Installing packages - please wait 1-2 minutes...
call npm install
if errorlevel 1 goto NPM_FAIL
goto BUILD_EXE

:SKIP_NPM
echo [2/3] Packages already installed.

:BUILD_EXE
echo.
echo [3/3] Building install.exe - please wait 2-3 minutes...
call npm run build:win
if errorlevel 1 goto BUILD_FAIL

echo.
echo ========================================================
echo   SUCCESS! Opening install.exe ...
echo ========================================================
if exist "%~dp0release\install.exe" (
  start "" "%~dp0release\install.exe"
) else (
  start explorer "%~dp0release"
)
echo.
echo Done! You can close this window after installation finishes.
pause
exit /b 0

:NO_EXTRACT
echo [ERROR] package.json not found!
echo Please right-click the ZIP file and select "Extract All..." first.
echo Do NOT run this file directly inside the ZIP archive.
echo.
pause
exit /b 1

:NO_WINGET
echo [ERROR] Please install Node.js LTS from https://nodejs.org
echo After installing Node.js, double-click INSTALL_FixitShieledPro.bat again.
start https://nodejs.org
echo.
pause
exit /b 1

:RESTART_AFTER_NODE
echo [INFO] Node.js installation finished.
echo Please close this window and double-click INSTALL_FixitShieledPro.bat one more time.
echo.
pause
exit /b 0

:NPM_FAIL
echo.
echo [ERROR] npm install failed. Please check your internet connection and try again.
echo.
pause
exit /b 1

:BUILD_FAIL
echo.
echo [ERROR] Building install.exe failed.
echo Tip: You can still run the app immediately by double-clicking START_NOW.bat
echo.
pause
exit /b 1
