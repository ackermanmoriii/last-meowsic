FROM python:3.9-slim

# نصب FFmpeg (حیاتی برای پخش موزیک)
RUN apt-get update && \
    apt-get install -y ffmpeg && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt .
RUN pip install --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

COPY . .

# تنظیم پورت روی 8080 (استاندارد Fly.io)
ENV PYTHONUNBUFFERED=1
EXPOSE 8080

# اجرای برنامه روی پورت 8080
CMD ["gunicorn", "-b", "0.0.0.0:8080", "--workers", "1", "--threads", "8", "app:app"]