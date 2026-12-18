@echo off
chcp 65001 >nul
title Fixit Shieled Pro - Quick Start
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo กำลังติดตั้ง Node.js อัตโนมัติ...
  winget install -e --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
  set "PATH=%PATH%;C:\Program Files\nodejs"
)

if not exist "node_modules" (
  echo กำลังติดตั้งแพ็กเกจครั้งแรก...
  call npm install
  if errorlevel 1 ( pause & exit /b 1 )
)

echo กำลังเปิด Fixit Shieled Pro ...
call npm start
