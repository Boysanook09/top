@echo off
title เริ่มใช้งานระบบจัดการการซ่อมเครื่องใช้ไฟฟ้า
color 0B

echo.
echo ================================================
echo       🚀 เริ่มใช้งานระบบฯ 🚀
echo ================================================
echo.

echo ตรวจสอบ Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ กรุณาติดตั้ง Node.js ก่อน
    echo 📥 ดาวน์โหลดจาก: https://nodejs.org
    start https://nodejs.org
    pause
    exit /b 1
)

echo ✅ Node.js พร้อมใช้งาน
echo.
echo 🔧 กำลังเตรียมระบบ...

if not exist "node_modules" (
    echo กำลังติดตั้ง dependencies...
    call npm install
)

if not exist "prisma\dev.db" (
    echo กำลังสร้างฐานข้อมูล...
    call npx prisma generate
    call npx prisma db push
    call npm run db:seed
)

echo.
echo ✅ ระบบพร้อมใช้งานแล้ว!
echo.
echo 🌐 กำลังเปิดเว็บไซต์...
timeout /t 2 >nul
start http://localhost:3000

echo.
echo 📋 ข้อมูลสำคัญ:
echo   • เว็บไซต์: http://localhost:3000
echo   • กด Ctrl+C เพื่อหยุดระบบ
echo   • เริ่มต้นด้วยการตั้งค่าข้อมูลร้าน
echo.

call npm run dev
