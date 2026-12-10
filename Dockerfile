FROM node:20-bookworm-slim

# جلوگیری از پرامپت‌های تعاملی حین نصب
ENV DEBIAN_FRONTEND=noninteractive

# 1. نصب پیش‌نیازهای سیستمی، کامپایلرها و socat (برای انتقال پورت پنل)
RUN apt-get update && apt-get install -y \
    ffmpeg \
    python3 \
    python3-pip \
    python-is-python3 \
    build-essential \
    git \
    curl \
    libsodium-dev \
    libopus-dev \
    socat \
    && rm -rf /var/lib/apt/lists/*

# 2. نصب yt-dlp برای پخش از یوتیوب
RUN pip3 install --break-system-packages -U yt-dlp

WORKDIR /app

# 3. کپی فایل‌های پکیج
COPY package*.json ./

# 4. کپی کردن پوشه vendor (بسیار حیاتی برای کتابخانه تی‌اسپیک)
COPY vendor ./vendor

# 5. حذف فایل قفل ویندوزی برای جلوگیری از تداخل در لینوکس
RUN rm -f package-lock.json

# 6. نصب پکیج‌های نود جی اس
RUN npm install --legacy-peer-deps --no-audit --no-fund

# 7. کپی بقیه فایل‌ها و بیلد پروژه
COPY . .
RUN npm run build

# 8. باز کردن پورت 8080 برای Altare
EXPOSE 8080

# 9. اجرای اسکریپت شروع
CMD ["sh", "./start.sh"]
