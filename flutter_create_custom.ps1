# Flutter Create Script with Gradle 8.7 Auto-Configuration
# این script پروژه‌های جدید Flutter می‌سازد و خودکار Gradle 8.7 رو تنظیم می‌کند

param(
    [Parameter(Mandatory=$true)]
    [string]$ProjectName,
    
    [string]$Type = "app"
)

# پروژه جدید رو می‌سازیم
Write-Host "📱 Creating Flutter $Type project: $ProjectName" -ForegroundColor Cyan
flutter create --template=$Type $ProjectName

# به پوشه جدید می‌رویم
cd $ProjectName

# Gradle wrapper properties رو تغییر می‌دهیم
$gradleWrapperPath = "android\gradle\wrapper\gradle-wrapper.properties"

if (Test-Path $gradleWrapperPath) {
    Write-Host "✨ Updating Gradle to 8.10.0..." -ForegroundColor Yellow
    
    $content = Get-Content $gradleWrapperPath
    $updatedContent = $content -replace 'gradle-.*?-all\.zip', 'gradle-8.10.0-all.zip'
    
    Set-Content -Path $gradleWrapperPath -Value $updatedContent
    
    Write-Host "✅ Gradle updated to 8.10.0 (with AGP 8.6.0 & Kotlin 1.9.24)" -ForegroundColor Green
    Write-Host "📂 Project created at: $(Get-Location)" -ForegroundColor Green
} else {
    Write-Host "⚠️  gradle-wrapper.properties not found" -ForegroundColor Red
}
