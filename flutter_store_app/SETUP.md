# 🚀 Hướng Dẫn Chạy Flutter App

## 1️⃣ Chuẩn Bị

- Đảm bảo Laravel API đang chạy: `php artisan serve`
- Biết IP của máy tính

## 2️⃣ Cấu Hình API URL

**File**: `lib/utils/constants.dart`

Dòng 4:
```dart
static const String baseUrl = 'http://10.0.2.2:8000/api';
```

Thay `10.0.2.2` bằng:
- **Android Emulator**: `10.0.2.2` (mặc định)
- **Physical Phone + Local Network**: IP của máy (ví dụ `192.168.1.100`)
- **Windows Command**: `ipconfig` để tìm IP

## 3️⃣ Cài Đặt Packages

```bash
cd flutter_store_app
flutter pub get
```

## 4️⃣ Chạy Ứng Dụng

```bash
# Trên Android Emulator
flutter run

# Trên Physical Device
flutter devices
flutter run -d <device_id>

# Hot Reload (Ctrl+R trong terminal)
```

## 5️⃣ Đăng Nhập Test

**Email**: `customer@example.com`
**Password**: `password123`

Hoặc tạo tài khoản mới bằng nút Đăng Ký.

## 6️⃣ Kiểm Tra

✅ Đăng nhập thành công
✅ Xem được mã sinh viên trong Profile
✅ Duyệt sản phẩm
✅ Thêm vào giỏ hàng
✅ Đặt hàng
✅ Xem đơn hàng

## ⚠️ Nếu Có Lỗi

### Không kết nối API
- Kiểm tra API có chạy: `php artisan serve`
- Kiểm tra IP trong `constants.dart`
- Kiểm tra firewall cho phép port 8000

### Flutter không hoạt động
```bash
flutter clean
flutter pub get
flutter run
```

### Cần build APK
```bash
flutter build apk --release
# File sẽ ở: build/app/outputs/flutter-apk/app-release.apk
```

---

**Chỉ cần 3 bước:**
1. Update API URL
2. `flutter pub get`
3. `flutter run`

Done! ✅
