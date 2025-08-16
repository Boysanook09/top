@echo off
title ระบบจัดการการซ่อมเครื่องใช้ไฟฟ้า
color 0B

echo.
echo ================================================
echo     🔧 ระบบจัดการการซ่อมเครื่องใช้ไฟฟ้า 🔧
echo ================================================
echo.

cd /d "%~dp0"

echo ตรวจสอบระบบ...
if not exist "node_modules" (
    echo ❌ ระบบยังไม่ได้ติดตั้ง
    echo 💡 กรุณารันไฟล์ 02-install-system.bat ก่อน
    pause
    exit /b 1
)

node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js ไม่พร้อมใช้งาน
    echo 💡 กรุณารีสตาร์ทคอมพิวเตอร์หรือติดตั้ง Node.js ใหม่
    pause
    exit /b 1
)

echo ✅ ระบบพร้อมใช้งาน
echo.
echo 🌐 กำลังเปิดเว็บไซต์...
timeout /t 2 >nul
start http://localhost:3000

echo.
echo 📋 ข้อมูลการใช้งาน:
echo   • เว็บไซต์: http://localhost:3000
echo   • กด Ctrl+C เพื่อหยุดระบบ
echo   • ปิด Terminal นี้เพื่อปิดระบบ
echo.
echo 🎯 สิ่งที่ทำได้:
echo   • รับงานซ่อมใหม่
echo   • ติดตามสถานะการซ่อม
echo   • คิดเงินและออกใบเสร็จ
echo   • ออกใบรับประกัน
echo   • ดูรายงานและสถิติ
echo.

npm run dev
