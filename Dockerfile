FROM node:20-slim

# جلوگیری از پرامپت‌های تعاملی هنگام نصب
ENV DEBIAN_FRONTEND=noninteractive

# نصب تمام پیش‌نیازهای سیستمی، کامپایلرها و کتابخانه‌های صوتی
RUN apt-get update && apt-get install -y \
    ffmpeg \
    python3 \
    python3-pip \
    python3-venv \
    build-essential \
    git \
    curl \
    libsodium-dev \
    libopus-dev \
    && rm -rf /var/lib/apt/lists/*

# نصب yt-dlp برای پخش از یوتیوب
RUN pip3 install --break-system-packages -U yt-dlp

WORKDIR /app

# کپی فایل‌های پکیج و نصب وابستگی‌ها با دور زدن خطاهای Peer Dependency
COPY package*.json ./
RUN npm install --legacy-peer-deps

# کپی بقیه فایل‌ها و بیلد
COPY . .
RUN npm run build

# پورت پنل وب
EXPOSE 8787

# دستور اجرا
CMD ["npm", "start"]
