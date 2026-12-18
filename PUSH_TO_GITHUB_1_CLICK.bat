@echo off
chcp 65001 >nul
title Fixit Shieled Pro - 1-Click Push to GitHub
cd /d "%~dp0"

echo ========================================================
echo   Fixit Shieled Pro - อัปโหลดขึ้น GitHub อัตโนมัติ
echo ========================================================
echo.

where git >nul 2>nul
if errorlevel 1 (
  echo [!] ไม่พบ Git กำลังติดตั้ง Git ให้อัตโนมัติ...
  winget install -e --id Git.Git --accept-package-agreements --accept-source-agreements
  set "PATH=%PATH%;C:\Program Files\Git\cmd"
  where git >nul 2>nul
  if errorlevel 1 (
    echo กรุณาปิดหน้าต่างนี้แล้วดับเบิลคลิก PUSH_TO_GITHUB_1_CLICK.bat อีกครั้ง
    pause
    exit /b 0
  )
)

set /p REPO_URL=วางลิงก์ GitHub Repository ของคุณ (เช่น https://github.com/user/fixit-shieled-pro.git): 
if "%REPO_URL%"=="" (
  echo [X] ไม่ได้ใส่ลิงก์ Repository
  pause
  exit /b 1
)

if not exist ".git" (
  git init
  git branch -M main
)
git add .
git commit -m "Upload Fixit Shieled Pro" >nul 2>nul
git remote remove origin >nul 2>nul
git remote add origin "%REPO_URL%"
echo กำลังอัปโหลดไฟล์ขึ้น GitHub ...
git push -u origin main --force
if errorlevel 1 (
  echo [X] อัปโหลดไม่สำเร็จ กรุณาล็อกอิน GitHub ในหน้าต่างที่เด้งขึ้นมาแล้วลองใหม่
  pause
  exit /b 1
)

set "ACTIONS_URL=%REPO_URL:.git=%/actions"
echo.
echo ========================================================
echo   อัปโหลดสำเร็จ! กำลังเปิดหน้า GitHub Actions ให้ดาวน์โหลด install.exe
echo ========================================================
start "" "%ACTIONS_URL%"
pause
