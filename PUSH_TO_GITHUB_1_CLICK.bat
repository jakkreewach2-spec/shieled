@echo off
title Fixit Shieled Pro - Push to GitHub
cd /d "%~dp0"

if not exist "package.json" goto NO_EXTRACT

where git >nul 2>nul
if not errorlevel 1 goto GIT_OK

echo Installing Git automatically...
where winget >nul 2>nul
if errorlevel 1 goto NO_GIT
winget install -e --id Git.Git --accept-package-agreements --accept-source-agreements
set "PATH=%PATH%;C:\Program Files\Git\cmd"
where git >nul 2>nul
if errorlevel 1 goto RESTART_GIT

:GIT_OK
echo.
set /p REPO_URL=Paste your GitHub Repository URL (e.g. https://github.com/user/fixit-shieled-pro.git): 
if "%REPO_URL%"=="" goto NO_URL

if not exist ".git" git init
git branch -M main
git add .
git commit -m "Upload Fixit Shieled Pro"
git remote remove origin >nul 2>nul
git remote add origin "%REPO_URL%"
echo Uploading to GitHub...
git push -u origin main --force
if errorlevel 1 goto PUSH_FAIL

set "ACTIONS_URL=%REPO_URL:.git=%/actions"
echo.
echo Upload complete! Opening GitHub Actions...
start "" "%ACTIONS_URL%"
pause
exit /b 0

:NO_EXTRACT
echo [ERROR] Please Extract All files from the ZIP first!
pause
exit /b 1

:NO_GIT
echo [ERROR] Please install Git from https://git-scm.com first.
start https://git-scm.com
pause
exit /b 1

:RESTART_GIT
echo Git installed. Please close this window and double-click PUSH_TO_GITHUB_1_CLICK.bat again.
pause
exit /b 0

:NO_URL
echo [ERROR] Repository URL cannot be empty.
pause
exit /b 1

:PUSH_FAIL
echo [ERROR] Git push failed. Please sign in to GitHub when prompted and try again.
pause
exit /b 1
