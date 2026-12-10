FROM node:20-bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

# نصب پیش‌نیازها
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
    && rm -rf /var/lib/apt/lists/*

RUN pip3 install --break-system-packages -U yt-dlp

WORKDIR /app

COPY package*.json ./

# 🔥 این خط جادویی است: فایل قفل ویندوزی را پاک می‌کند تا npm از صفر نصب کند
RUN rm -f package-lock.json

# نصب پکیج‌ها (حالا بدون تداخل)
RUN npm install --legacy-peer-deps --no-audit --no-fund

COPY . .
RUN npm run build

EXPOSE 8787

CMD ["npm", "start"]
