FROM node:20-bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

# نصب ابزارهای کامپایل و کتابخانه‌های صوتی روی دبیان ۱۲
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

# نصب yt-dlp (در دبیان ۱۲ نیاز به فلگ break-system-packages دارد)
RUN pip3 install --break-system-packages -U yt-dlp

WORKDIR /app

COPY package*.json ./

# نصب پکیج‌های نود جی اس
RUN npm install --legacy-peer-deps --no-audit --no-fund

COPY . .
RUN npm run build

EXPOSE 8787

CMD ["npm", "start"]
