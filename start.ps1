# PowerShell Script สำหรับรันโปรเจกต์
# ชื่อไฟล์: start.ps1

Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "        ระบบจัดการการซ่อมเครื่องใช้ไฟฟ้า" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "กำลังตรวจสอบ Node.js..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version 2>$null
    Write-Host "✅ Node.js ติดตั้งแล้ว: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Node.js ไม่ได้ติดตั้ง" -ForegroundColor Red
    Write-Host ""
    Write-Host "📋 กรุณาทำตามขั้นตอนต่อไปนี้:" -ForegroundColor Yellow
    Write-Host "1. ไปที่ https://nodejs.org"
    Write-Host "2. ดาวน์โหลด LTS Version"
    Write-Host "3. ติดตั้งและรีสตาร์ทคอมพิวเตอร์"
    Write-Host "4. รันไฟล์นี้อีกครั้ง"
    Write-Host ""
    Read-Host "กด Enter เพื่อปิด"
    exit 1
}

Write-Host ""
Write-Host "กำลังติดตั้ง Dependencies..." -ForegroundColor Yellow
npm install
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ การติดตั้ง Dependencies ล้มเหลว" -ForegroundColor Red
    Read-Host "กด Enter เพื่อปิด"
    exit 1
}

Write-Host ""
Write-Host "กำลังตั้งค่าฐานข้อมูล..." -ForegroundColor Yellow
npx prisma generate
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ การสร้าง Prisma client ล้มเหลว" -ForegroundColor Red
    Read-Host "กด Enter เพื่อปิด"
    exit 1
}

npx prisma db push
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ การสร้างฐานข้อมูลล้มเหลว" -ForegroundColor Red
    Read-Host "กด Enter เพื่อปิด"
    exit 1
}

Write-Host ""
Write-Host "✅ ติดตั้งเสร็จสิ้น!" -ForegroundColor Green
Write-Host ""
Write-Host "🚀 กำลังเริ่ม Development Server..." -ForegroundColor Cyan
Write-Host "🌐 เปิดเบราว์เซอร์ไปที่: http://localhost:3000" -ForegroundColor Green
Write-Host "🛑 กด Ctrl+C เพื่อหยุด server" -ForegroundColor Yellow
Write-Host ""

npm run dev
