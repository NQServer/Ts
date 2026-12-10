#!/bin/sh

# انتقال ترافیک از پورت 8080 (که Altare باز می‌کند) به پورت 8787 (که پنل بات روی آن کار می‌کند)
socat TCP-LISTEN:8080,fork,reuseaddr TCP:127.0.0.1:8787 &

# اجرای اصلی بات
exec npm start
