FROM node:20-slim

# جلوگیری از پرامپت‌های تعاملی
ENV DEBIAN_FRONTEND=noninteractive

# نصب تمام ابزارهای کامپایل و کتابخانه‌های صوتی/شبکه‌ای
RUN apt-get update && apt-get install -y \
    ffmpeg \
    python3 \
    python3-pip \
    python3-dev \
    python3-venv \
    build-essential \
    git \
    curl \
    libtool \
    autoconf \
    automake \
    pkg-config \
    libsodium-dev \
    libopus-dev \
    libasound2-dev \
    libpulse-dev \
    libavahi-compat-libdnssd-dev \
    && rm -rf /var/lib/apt/lists/*

# نصب yt-dlp
RUN pip3 install --break-system-packages -U yt-dlp

WORKDIR /app

# کپی فایل‌های پکیج
COPY package*.json ./

# نصب وابستگی‌ها (با فلگ foreground-scripts برای دیدن خطای دقیق در صورت وجود)
RUN npm install --legacy-peer-deps --no-audit --no-fund --foreground-scripts

# کپی بقیه فایل‌ها و بیلد
COPY . .
RUN npm run build

EXPOSE 8787

CMD ["npm", "start"]
