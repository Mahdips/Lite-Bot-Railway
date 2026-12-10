# Lite Bot — Railway

ربات تلگرام فروش اشتراک VPN با وب‌پنل مدیریت، آماده‌ی اجرا روی [Railway](https://railway.com) — بدون سرور، بدون systemd، بدون دانش لینوکس.

👉 **[آموزش نصب روی Railway](README-railway.md)**

## این نسخه چیست

همان ربات [Lite-Bot](https://github.com/Mahdips/Lite-Bot) است که روی سرور لینوکسی نصب می‌شود؛ کد هر دو یکی است و این ریپو فقط فایل‌های Railway را کنارش دارد:

| فایل | کار |
|---|---|
| `Dockerfile` | تصویر اجرا (Python 3.12)؛ ربات و وب‌پنل در یک پروسه |
| `railway.toml` | تنظیمات ساخت و بررسی سلامت |
| `.dockerignore` | بیرون‌ماندن تنظیمات، دیتابیس و فایل‌های اضافه از تصویر |

نام برند، محصولات، پنل‌ها و تنظیمات را از وب‌پنل وارد می‌کنی؛ در تصویر هیچ تنظیم یا رازی پخته نمی‌شود.

## خلاصه‌ی راه‌اندازی

1. Railway → **New Project → Deploy from GitHub repo** ← همین ریپو
2. Variables: `BOT_TOKEN`، `ADMIN_IDS`، `WEB_ADMIN_PASSWORD`
3. **Settings → Volumes → Add Volume** با مسیر `/app/data` (وگرنه با هر دیپلوی دیتابیس پاک می‌شود)
4. **Settings → Networking → Generate Domain** ← پنل: `https://<دامنه>/admin`

جزئیات، نکته‌های پلن رایگان و عیب‌یابی در [آموزش نصب](README-railway.md) است.

## کد قدیمی

نسخه‌ی قبلی این ریپو (AVAL BOT) در شاخه‌ی [`aval-legacy`](../../tree/aval-legacy) نگه داشته شده و دیگر به‌روز نمی‌شود.
