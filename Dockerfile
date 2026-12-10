FROM node:20-slim

# نصب پیش‌نیازهای سیستمی (اضافه شدن build-essential و git)
RUN apt-get update && apt-get install -y \
    ffmpeg \
    python3 \
    python3-pip \
    build-essential \
    git \
    && rm -rf /var/lib/apt/lists/*

# نصب yt-dlp
RUN pip3 install --break-system-packages -U yt-dlp

WORKDIR /app

# کپی فایل‌های پکیج و نصب وابستگی‌ها
COPY package*.json ./
RUN npm install --unsafe-perm

# کپی بقیه فایل‌ها و بیلد پروژه
COPY . .
RUN npm run build

# پورت پیش‌فرض
EXPOSE 8787

CMD ["npm", "start"]
