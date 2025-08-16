@echo off
title ตรวจสอบและติดตั้งระบบ
color 0A

echo.
echo ================================================
echo       ระบบจัดการการซ่อมเครื่องใช้ไฟฟ้า
echo          ตรวจสอบและติดตั้งระบบ
echo ================================================
echo.

echo [1/4] ตรวจสอบ Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Node.js ไม่ได้ติดตั้ง
    echo.
    echo 📥 กรุณาดาวน์โหลดและติดตั้ง Node.js จาก:
    echo    https://nodejs.org
    echo.
    echo 💡 เลือก LTS version ^(ปุ่มสีเขียวด้านซ้าย^)
    echo 🔄 หลังติดตั้งแล้ว รีสตาร์ท VS Code และรันไฟล์นี้อีกครั้ง
    echo.
    start https://nodejs.org
    pause
    exit /b 1
) else (
    for /f %%i in ('node --version') do set NODE_VERSION=%%i
    echo ✅ Node.js ติดตั้งแล้ว: %NODE_VERSION%
)

echo.
echo [2/4] ตรวจสอบ npm...
npm --version >nul 2>&1
if errorlevel 1 (
    echo ❌ npm ไม่พร้อมใช้งาน
    pause
    exit /b 1
) else (
    for /f %%i in ('npm --version') do set NPM_VERSION=%%i
    echo ✅ npm พร้อมใช้งาน: %NPM_VERSION%
)

echo.
echo [3/4] ติดตั้ง Dependencies...
echo กรุณารอสักครู่...
call npm install
if errorlevel 1 (
    echo ❌ การติดตั้ง Dependencies ล้มเหลว
    echo 💡 ลองใช้คำสั่ง: npm cache clean --force
    pause
    exit /b 1
)
echo ✅ Dependencies ติดตั้งเสร็จแล้ว

echo.
echo [3.5/4] ติดตั้ง TypeScript types เพิ่มเติม...
call npm install --save-dev @types/react @types/react-dom @types/node
echo ✅ TypeScript types ติดตั้งเสร็จแล้ว

echo.
echo [4/4] ตั้งค่าฐานข้อมูล...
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
echo ✅ ฐานข้อมูลพร้อมใช้งาน

echo.
echo [4.5/4] เพิ่มข้อมูลเริ่มต้น...
call npm run db:seed
if errorlevel 1 (
    echo ⚠️ การเพิ่มข้อมูลเริ่มต้นล้มเหลว ^(ไม่สำคัญ^)
) else (
    echo ✅ ข้อมูลเริ่มต้นพร้อมแล้ว
)

echo.
echo ================================================
echo               🎉 ติดตั้งสำเร็จ! 🎉
echo ================================================
echo.
echo 🚀 กำลังเริ่มระบบ...
echo 🌐 เปิดเบราว์เซอร์ไปที่: http://localhost:3000
echo 🛑 กด Ctrl+C เพื่อหยุดระบบ
echo.

timeout /t 3 >nul
start http://localhost:3000
call npm run dev
