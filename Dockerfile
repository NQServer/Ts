FROM node:20-bullseye

# جلوگیری از پرامپت‌ها
ENV DEBIAN_FRONTEND=noninteractive

# نصب تمام ابزارها، درایورهای صوتی، و مهم‌تر از همه python-is-python3
RUN apt-get update && apt-get install -y \
    ffmpeg \
    python3 \
    python3-pip \
    python-is-python3 \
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
    && rm -rf /var/lib/apt/lists/*

# آپدیت پکیج منیجر و نصب yt-dlp
RUN npm install -g npm@latest node-gyp
RUN pip3 install --break-system-packages -U yt-dlp

WORKDIR /app

COPY package*.json ./

# نصب وابستگی‌ها با دسترسی روت
RUN npm install --unsafe-perm --legacy-peer-deps --no-audit --no-fund

COPY . .
RUN npm run build

EXPOSE 8787

CMD ["npm", "start"]
