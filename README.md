<div align="center">

# 💀 `ctos-login` — Watch Dogs Style SSH Banner

**Turn your plain Ubuntu/Linux SSH login into a live ctOS / DedSec hacker terminal.**  
*Animated loading bar · Terminal image rendering · Glitching ASCII title · Live system & security telemetry*

![License: MIT](https://img.shields.io/badge/License-MIT-brightgreen.svg)
![Bash](https://img.shields.io/badge/Shell-Bash-4EAA25.svg)
![Platform](https://img.shields.io/badge/Platform-Ubuntu%20%2F%20Linux-E95420.svg)

[🇬🇧 English](#-features) · [🇮🇷 فارسی](#-راهنمای-فارسی)

</div>

---

## ✨ Features

- 🟢 **Animated `Connecting` Bar** — Retro pixel-green progress bar before login.
- 🖼️ **Terminal Image Rendering (`chafa`)** — Displays any `.jpg` or `.png` image line-by-line right in your terminal (optional).
- ⚡ **Glitching `figlet` Banner** — Customizable title with a **White → Red → Neon Green** glitch reveal.
- 💬 **Cyberpunk Quotes** — Typewriter-animated status lines.
- 📊 **Live System & Security Telemetry**:
  - `NODE_HOST` & active online users
  - `SERVER_IP` & incoming SSH client IP
  - `LOCAL_TIME` with timezone
  - `UPTIME` & `FAILED_AUTH` (24h failed SSH login attempts)
  - Dedicated hardware section: `CPU_USAGE`, `RAM_USAGE`, `DISK_USAGE`
- 🔒 **SSH-Only Trigger** — Runs cleanly once per SSH session (`$SSH_CONNECTION`) and won't clutter subshells.

---

## 🚀 Quick Install

### One-Line Install (Includes Default Image)

```bash
curl -fsSL https://raw.githubusercontent.com/nonnoqteh/ctos-login/main/install.sh | bash -s -- --name "YourName"
```

*(Uses the built-in green hands image automatically! Pass `--image "https://..."` for a custom image, `--image none` to disable the image, or omit flags to run interactively.)*

### Git Clone Install

Clone the repository and run the interactive installer:

```bash
git clone https://github.com/nonnoqteh/ctos-login.git
cd ctos-login
chmod +x install.sh uninstall.sh banner.sh
./install.sh
```

The installer will ask for:
1. **Your custom banner text** (e.g. `non.noqteh`, `DedSec`, your server name, etc.)
2. **Optional image path** (e.g. `~/hands.jpg` or `~/skull.png` — leave empty to skip)

It automatically installs `figlet` and `chafa` (on `apt`, `dnf`, or `pacman`) and hooks into `~/.bashrc`.

---

## ⚡ One-Line Flag Install

Skip the prompts by passing `--name` and `--image` directly:

```bash
./install.sh --name "YourName" --image ~/your-image.jpg
```

---

## 🧪 Test Without Disconnecting

Preview the full animation immediately in your current SSH session:

```bash
DEDSEC_SHOWN= SSH_CONNECTION=1 bash
```

*(Type `exit` afterwards to return to your normal shell.)*

---

## ⚙️ Customization

All settings are stored in `~/.config/ctos-login/config`. Edit it anytime without re-installing:

```bash
nano ~/.config/ctos-login/config
```

| Variable | Description | Example |
| :--- | :--- | :--- |
| `BANNER_TEXT` | Text rendered by `figlet` | `"non.noqteh"` |
| `IMAGE_PATH` | Path to `.jpg`/`.png` image (empty = disabled) | `"/home/user/.config/ctos-login/banner.jpg"` |
| `CHAFA_SIZE` | Width × Height of rendered image | `"60x20"` |
| `CHAFA_SYMBOLS` | `chafa` symbol style (`half`, `braille`, `block`) | `"half"` |
| `QUOTE_1`..`3` | Custom typewriter lines below the banner | `"[+] Everything is connected."` |

---

## 💡 Pro Tips

- **Enable Failed Login Counter (`FAILED_AUTH`)** for non-root users:
  ```bash
  sudo usermod -aG adm $USER
  ```
- **Set Server Timezone** (e.g. Tehran):
  ```bash
  sudo timedatectl set-timezone Asia/Tehran
  ```

---

## 🗑️ Uninstall

Remove everything cleanly in one command:

```bash
./uninstall.sh
```

---

## 🇮🇷 راهنمای فارسی

<div dir="rtl">

ظاهر صفحه ورود SSH سرور اوبونتو یا لینوکس خودتان را شبیه ترمینال هکرهای بازی **Watch Dogs (ctOS / DedSec)** کنید!

### ✨ امکانات
- 🟢 **نوار لودینگ `Connecting`** با ظاهر سبز پیکسلی در لحظه ورود
- 🖼️ **نمایش عکس در ترمینال (`chafa`)** — هر عکس `.jpg` یا `.png` دلخواهی را به صورت خط‌به‌خط و متحرک رندر می‌کند (اختیاری)
- ⚡ **افکت گلیچ روی نام دلخواه** — نمایش اسم شما با فونت `figlet` و تغییر رنگ **سفید ← قرمز ← سبز نئونی**
- 💬 **جملات هکری** با افکت تایپ شدن
- 📊 **نمایش اطلاعات زنده سرور و امنیت**:
  - نام هاست (`NODE_HOST`) و کاربران آنلاین
  - آی‌پی سرور (`SERVER_IP`) و آی‌پی کلاینت شما
  - تاریخ و ساعت به همراه منطقه زمانی (`LOCAL_TIME`)
  - آپتایم (`UPTIME`) و تعداد ورودهای ناموفق ۲۴ ساعت اخیر (`FAILED_AUTH`)
  - بخش مجزای سخت‌افزار: مصرف **CPU**، **RAM** و **Disk**
- 🔒 **فقط هنگام SSH اجرا می‌شود** تا توی شل‌های عادی و تکراری مزاحم نشود

### 🚀 نصب سریع

#### نصب یک‌خطی (همراه با عکس پیش‌فرض، بدون نیاز به Git):

</div>

```bash
curl -fsSL https://raw.githubusercontent.com/nonnoqteh/ctos-login/main/install.sh | bash -s -- --name "YourName"
```

<div dir="rtl">

*(عکس دست‌های سبز به صورت خودکار دانلود و تنظیم می‌شود! برای عکس دلخواه `--image "https://..."` و برای بدون عکس `--image none` بدهید.)*

#### نصب با Git Clone:

</div>

```bash
git clone https://github.com/nonnoqteh/ctos-login.git
cd ctos-login
chmod +x install.sh uninstall.sh banner.sh
./install.sh
```

<div dir="rtl">

اسکریپت نصب از شما می‌پرسد:
1. **متن دلخواه بنر** (مثلاً `non.noqteh` یا اسم سرور خودتان)
2. **مسیر عکس دلخواه** (مثلاً `~/hands.jpg` — اگر نمی‌خواهید خالی بگذارید)

پکیج‌های `figlet` و `chafa` به صورت خودکار نصب می‌شوند و تنظیمات به `~/.bashrc` اضافه می‌گردد.

### ⚡ نصب یک‌خطی با فلگ (بدون سوال)

</div>

```bash
./install.sh --name "YourName" --image ~/your-image.jpg
```

<div dir="rtl">

### 🧪 تست بدون قطع کردن SSH

</div>

```bash
DEDSEC_SHOWN= SSH_CONNECTION=1 bash
```

<div dir="rtl">

### ⚙️ شخصی‌سازی
هر زمان خواستید می‌توانید تنظیمات را از فایل `~/.config/ctos-login/config` تغییر دهید:

</div>

```bash
nano ~/.config/ctos-login/config
```

<div dir="rtl">

- **فعال‌سازی شمارش ورودهای ناموفق برای یوزرهای غیر از `root`**:

</div>

```bash
sudo usermod -aG adm $USER
```

<div dir="rtl">

- **تنظیم ساعت سرور روی منطقه زمانی ایران**:

</div>

```bash
sudo timedatectl set-timezone Asia/Tehran
```

<div dir="rtl">

### 🗑️ حذف کامل

</div>

```bash
./uninstall.sh
```

---

<div align="center">
Made with 💻 & ☕ · Licensed under the <a href="./LICENSE">MIT License</a>
</div>
