# Flutter Store App - Setup Script
# Cách dùng: Mở PowerShell tại thư mục flutter_store_app và chạy:
#   Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process
#   .\setup.ps1

Write-Host "╔════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  FLUTTER STORE APP - SETUP SCRIPT         ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Bước 1: Kiểm tra Flutter
Write-Host "📱 Kiểm tra Flutter..." -ForegroundColor Yellow
$flutterCheck = flutter --version 2>$null
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Flutter đã cài đặt" -ForegroundColor Green
} else {
    Write-Host "❌ Flutter chưa cài đặt" -ForegroundColor Red
    exit
}

# Bước 2: Cài đặt packages
Write-Host ""
Write-Host "📦 Cài đặt packages..." -ForegroundColor Yellow
flutter clean
flutter pub get
Write-Host "✅ Packages đã cài đặt" -ForegroundColor Green

# Bước 3: Hướng dẫn cấu hình
Write-Host ""
Write-Host "⚙️ CẤU HÌNH API:" -ForegroundColor Yellow
Write-Host ""
Write-Host "Mở file: lib/utils/constants.dart" -ForegroundColor Cyan
Write-Host "Tìm dòng 4 và thay:" -ForegroundColor Cyan
Write-Host ""
Write-Host "  static const String baseUrl = 'http://10.0.2.2:8000/api';" -ForegroundColor Green
Write-Host ""
Write-Host "Hoặc nếu dùng Physical Device:" -ForegroundColor Cyan
Write-Host "  static const String baseUrl = 'http://YOUR_IP:8000/api';" -ForegroundColor Green
Write-Host ""
Write-Host "Tìm IP trên Windows:" -ForegroundColor Cyan
Write-Host "  Mở Command Prompt" -ForegroundColor White
Write-Host "  Gõ: ipconfig" -ForegroundColor White
Write-Host "  Tìm IPv4 Address" -ForegroundColor White
Write-Host ""

# Bước 4: Chạy app
Write-Host "🚀 CHẠY APP:" -ForegroundColor Yellow
Write-Host "  flutter run" -ForegroundColor Green
Write-Host ""

Write-Host "✅ Setup xong! Sẵn sàng chạy app." -ForegroundColor Green
Write-Host ""
