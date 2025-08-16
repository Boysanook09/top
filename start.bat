@echo off
echo ===============================================
echo        ระบบจัดการการซ่อมเครื่องใช้ไฟฟ้า
echo ===============================================
echo.

echo กำลังตรวจสอบ Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js ไม่ได้ติดตั้ง
    echo.
    echo 📋 กรุณาทำตามขั้นตอนต่อไปนี้:
    echo 1. ไปที่ https://nodejs.org
    echo 2. ดาวน์โหลด LTS Version
    echo 3. ติดตั้งและรีสตาร์ทคอมพิวเตอร์
    echo 4. รันไฟล์นี้อีกครั้ง
    echo.
    pause
    exit /b 1
)

echo ✅ Node.js ติดตั้งแล้ว
node --version

echo.
echo กำลังติดตั้ง Dependencies...
call npm install
if errorlevel 1 (
    echo ❌ การติดตั้ง Dependencies ล้มเหลว
    pause
    exit /b 1
)

echo.
echo กำลังตั้งค่าฐานข้อมูล...
call npx prisma generate
if errorlevel 1 (
    echo ❌ การสร้าง Prisma client ล้มเหลว
    pause
    exit /b 1
)

call npx prisma db push
if errorlevel 1 (
    echo ❌ การสร้างฐานข้อมูลล้มเหลว
    pause
    exit /b 1
)

echo.
echo ✅ ติดตั้งเสร็จสิ้น!
echo.
echo 🚀 กำลังเริ่ม Development Server...
echo 🌐 เปิดเบราว์เซอร์ไปที่: http://localhost:3000
echo 🛑 กด Ctrl+C เพื่อหยุด server
echo.

call npm run dev
