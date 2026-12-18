@echo off
chcp 65001 >nul
title Fixit Shieled Pro - 1-Click Auto Installer
cd /d "%~dp0"

echo ========================================================
echo   Fixit Shieled Pro - Auto Installer (1-Click Setup)
echo ========================================================
echo.

:: 1. Check Node.js (auto-install via winget if missing)
where node >nul 2>nul
if errorlevel 1 (
  echo [1/3] ไม่พบ Node.js กำลังติดตั้ง Node.js ให้อัตโนมัติ...
  where winget >nul 2>nul
  if errorlevel 1 (
    echo [!] ไม่พบ winget กรุณาติดตั้ง Node.js จากหน้าเว็บที่เปิดขึ้น แล้วดับเบิลคลิกไฟล์นี้อีกครั้ง
    start https://nodejs.org
    pause
    exit /b 1
  )
  winget install -e --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
  set "PATH=%PATH%;C:\Program Files\nodejs;%LOCALAPPDATA%\Programs\nodejs"
  where node >nul 2>nul
  if errorlevel 1 (
    echo [!] ติดตั้ง Node.js เสร็จแล้ว กรุณาปิดหน้าต่างนี้แล้วดับเบิลคลิก INSTALL_FixitShieledPro.bat อีกครั้ง
    pause
    exit /b 0
  )
) else (
  echo [1/3] พบ Node.js พร้อมใช้งานแล้ว
)

:: 2. Install packages
if not exist "node_modules" (
  echo [2/3] กำลังติดตั้งไลบรารีของโปรแกรม (รอสักครู่)...
  call npm install
  if errorlevel 1 (
    echo [X] ติดตั้งแพ็กเกจไม่สำเร็จ กรุณาตรวจสอบอินเทอร์เน็ตแล้วลองใหม่
    pause
    exit /b 1
  )
) else (
  echo [2/3] พบไลบรารีครบแล้ว ข้ามขั้นตอนนี้
)

:: 3. Build 1-click install.exe and run it
echo [3/3] กำลังสร้างตัวติดตั้ง install.exe ...
call npm run build:win
if errorlevel 1 (
  echo [X] สร้าง install.exe ไม่สำเร็จ
  pause
  exit /b 1
)

echo.
echo ========================================================
echo   สร้างไฟล์เสร็จสมบูรณ์! กำลังเปิด install.exe ให้ติดตั้งทันที...
echo ========================================================
if exist "%~dp0release\install.exe" (
  start "" "%~dp0release\install.exe"
) else (
  start explorer "%~dp0release"
)
timeout /t 4 >nul
