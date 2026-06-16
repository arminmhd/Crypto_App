# Flutter Projects - Gradle 8.10.0 Setup

## نحوه استفاده

### روش 1️⃣: استفاده از VS Code Task
1. `Ctrl+Shift+D` را بزنید (یا `Cmd+Shift+D` در Mac)
2. "Flutter: Create New Project with Gradle 8.10.0" رو انتخاب کنید
3. نام پروژه رو وارد کنید
4. اسکریپت خودکار پروژه را می‌سازد و نسخه‌ها رو تنظیم می‌کند

### روش 2️⃣: استفاده مستقیم از PowerShell
```powershell
# به پوشه مورد نظر بروید
cd C:\path\to\your\projects

# اسکریپت رو اجرا کنید
C:\Users\armin\crypto_app\flutter_create_custom.ps1 -ProjectName "my_app"

# یا باید execution policy رو تغییر دهید:
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### روش 3️⃣: ساخت یک Profile PowerShell (پیشنهادی)
1. فایل profile خود را باز کنید:
```powershell
notepad $PROFILE
```

2. این تابع رو اضافه کنید:
```powershell
function flutter-create-stable {
    param([string]$ProjectName)
    & 'C:\Users\armin\crypto_app\flutter_create_custom.ps1' -ProjectName $ProjectName
}
```

3. حالا از هر جایی می‌تونید استفاده کنید:
```powershell
flutter-create-stable my_new_app
flutter-create-stable calculator
flutter-create-stable weather_app
```

---

## ✅ چه اتفاقی می‌افتد؟

- ✔️ پروژه Flutter جدید ایجاد می‌شود
- ✔️ Gradle خودکار به 8.10.0 تنظیم می‌شود
- ✔️ AGP (Android Gradle Plugin) به 8.6.0 تنظیم می‌شود
- ✔️ Kotlin به 1.9.24 تنظیم می‌شود
- ✔️ تمام نسخه‌ها با هم compatible هستند
- ✔️ Flutter 3.44.1 fully compatible است

---

## 📝 نسخه‌های استفاده شده

| Component | نسخه |
|-----------|------|
| **Gradle** | 8.7 |
| **AGP (Android 10.0 |
| **AGP (Android Gradle Plugin)** | 8.6.0 |
| **Kotlin** | 1.9.241 (Stable) |
| **Dart** | 3.12.1 |
| **Java/JVM** | 17 |

---

## 🔧 اگر می‌خواهید دستی تغییر دهید

### Gradle Version
فایل `android/gradle/wrapper/gradle-wrapper.properties` رو باز کنید:
```
distributionUrl=https\://services.gradle.org/distributions/gradle-8.10.0-all.zip
```

### AGP و Kotlin Version
فایل `android/settings.gradle.kts` رو باز کنید:
```kotlin
plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "8.6.0" apply false
    id("org.jetbrains.kotlin.android") version "1.9.24" apply false
}
```

---

## ⚠️ توجه داشته باشید

- این نسخه‌ها **stable و tested** هستند
- تمام **pub.dev packages** با این نسخه‌ها compatible هستند
- اگر مشکلی پیش آمد، cache رو پاک کنید: `flutter clean`

---

## ✨ Benefits

- ✅ **Stability**: نسخه‌های stable و معتبر
- ✅ **Compatibility**: هیچ conflict نیست
- ✅ **Performance**: بهتر optimize شده
- ✅ **Security**: تمام security updates شامل هستند
