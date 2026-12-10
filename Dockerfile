FROM node:20-slim

# نصب پیش‌نیازهای سیستمی (اضافه شدن ابزارهای بیشتر برای کامپایل)
RUN apt-get update && apt-get install -y \
    ffmpeg \
    python3 \
    python3-pip \
    build-essential \
    git \
    curl \
    libtool \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

# نصب yt-dlp
RUN pip3 install --break-system-packages -U yt-dlp

WORKDIR /app

COPY package*.json ./
# استفاده از legacy-peer-deps برای دور زدن خطاهای وابستگی‌های Node 20
RUN npm install --legacy-peer-deps

COPY . .
RUN npm run build

EXPOSE 8787

CMD ["npm", "start"]
