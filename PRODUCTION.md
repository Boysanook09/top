# Production Deployment Guide
# คู่มือการนำไปใช้งานจริง

## 🚀 การเตรียมระบบสำหรับใช้งานจริง

### 1. ปรับแต่งการตั้งค่า Production

#### แก้ไขไฟล์ .env:
```env
# Database - ใช้ PostgreSQL หรือ MySQL สำหรับ production
DATABASE_URL="postgresql://user:password@localhost:5432/repair_system"

# Security - เปลี่ยน secret key ใหม่
NEXTAUTH_SECRET="your-very-secure-secret-key-change-this"
NEXTAUTH_URL="https://yourdomain.com"

# App Settings
APP_NAME="ระบบจัดการการซ่อมเครื่องใช้ไฟฟ้า"
APP_VERSION="1.0.0"
```

### 2. Build สำหรับ Production
```bash
npm run build
npm start
```

### 3. ตัวเลือกการ Deploy

#### A. Deploy บน VPS/Server
```bash
# ติดตั้ง PM2 สำหรับจัดการ process
npm install -g pm2

# สร้างไฟล์ ecosystem.config.js
module.exports = {
  apps: [{
    name: 'repair-system',
    script: 'npm',
    args: 'start',
    env: {
      NODE_ENV: 'production',
      PORT: 3000
    }
  }]
}

# รัน production
pm2 start ecosystem.config.js
```

#### B. Deploy บน Vercel (แนะนำ)
```bash
npm install -g vercel
vercel login
vercel
```

#### C. Deploy บน Railway
1. Push code ไป GitHub
2. เชื่อมต่อ Railway กับ GitHub
3. เพิ่ม environment variables
4. Deploy อัตโนมัติ

### 4. ฐานข้อมูล Production

#### PostgreSQL (แนะนำ):
```bash
# ติดตั้ง PostgreSQL
# อัปเดต DATABASE_URL ใน .env
# รัน migration
npx prisma db push
```

#### MySQL:
```bash
# ติดตั้ง MySQL
# เปลี่ยน provider ใน schema.prisma เป็น "mysql"
# อัปเดต DATABASE_URL
# รัน migration
```

### 5. การสำรองข้อมูล

#### สำรองฐานข้อมูลอัตโนมัติ:
```bash
# สำหรับ PostgreSQL
pg_dump repair_system > backup_$(date +%Y%m%d).sql

# สำหรับ MySQL  
mysqldump repair_system > backup_$(date +%Y%m%d).sql
```

### 6. การจัดการ SSL Certificate

#### ใช้ Let's Encrypt:
```bash
sudo apt install certbot
sudo certbot --nginx -d yourdomain.com
```

### 7. Nginx Configuration
```nginx
server {
    listen 80;
    server_name yourdomain.com;
    
    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
```

### 8. Monitoring และ Maintenance

#### การติดตาม:
- ใช้ PM2 Monitor: `pm2 monit`
- ตั้งค่า Log rotation
- ติดตาม disk space และ memory

#### การอัปเดต:
```bash
git pull origin main
npm install
npm run build
pm2 restart repair-system
```

### 9. Security Checklist

- ✅ เปลี่ยน default passwords
- ✅ ตั้งค่า HTTPS
- ✅ อัปเดต dependencies เป็นประจำ
- ✅ ตั้งค่า firewall
- ✅ สำรองข้อมูลเป็นประจำ
- ✅ จำกัดสิทธิ์การเข้าถึง database

### 10. Performance Optimization

- ใช้ CDN สำหรับ static files
- ตั้งค่า caching
- Optimize database queries
- ใช้ compression middleware
