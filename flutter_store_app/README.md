# 📱 Flutter Online Store App

Ứng dụng mobile đầy đủ cho hệ thống quản lý cửa hàng online. Kết nối với Laravel API backend.

## ✨ Tính Năng

### 🔐 Xác thực
- Đăng ký tài khoản mới
- Đăng nhập an toàn với JWT
- Quản lý hồ sơ cá nhân
- Hiển thị Mã Sinh Viên

### 🛒 Mua Sắm
- Duyệt danh sách sản phẩm
- Tìm kiếm sản phẩm
- Lọc theo danh mục, giá
- Xem chi tiết sản phẩm
- Thêm vào giỏ hàng

### 🛍️ Giỏ Hàng & Thanh Toán
- Quản lý số lượng sản phẩm
- Tính tổng tiền tự động
- Chọn phương thức thanh toán
- Nhập địa chỉ giao hàng
- Đặt hàng

### 📦 Đơn Hàng
- Xem danh sách đơn hàng
- Lọc theo trạng thái
- Xem chi tiết đơn hàng
- Theo dõi trạng thái
- Thanh toán đơn hàng
- Hủy đơn hàng (nếu được phép)

## 📋 Danh Sách Màn Hình

1. **Login** - Đăng nhập
2. **Register** - Đăng ký
3. **Home** - Trang chủ (4 tab)
4. **Products** - Danh sách sản phẩm
5. **Product Detail** - Chi tiết sản phẩm
6. **Cart** - Giỏ hàng
7. **Checkout** - Thanh toán
8. **Orders** - Danh sách đơn hàng
9. **Order Detail** - Chi tiết đơn hàng
10. **Profile** - Hồ sơ cá nhân

## 🚀 Cách Chạy

### Bước 1: Cấu hình API URL
**File**: `lib/utils/constants.dart`

Thay IP (nếu cần):
```dart
static const String baseUrl = 'http://10.0.2.2:8000/api';
```

### Bước 2: Cài đặt packages
```bash
flutter pub get
```

### Bước 3: Chạy ứng dụng
```bash
flutter run
```

## 🔌 API Kết Nối

| Method | Endpoint | Mục đích |
|--------|----------|---------|
| POST | `/api/auth/register` | Đăng ký |
| POST | `/api/auth/login` | Đăng nhập |
| GET | `/api/auth/me` | Lấy thông tin user |
| GET | `/api/products` | Danh sách sản phẩm |
| GET | `/api/products/:id` | Chi tiết sản phẩm |
| POST | `/api/orders` | Tạo đơn hàng |
| GET | `/api/orders/:id` | Chi tiết đơn hàng |
| GET | `/api/orders` | Danh sách đơn hàng |
| PUT | `/api/orders/:id/status` | Cập nhật trạng thái |
| POST | `/api/orders/:id/pay` | Thanh toán |

## 📦 Công Nghệ

- **Flutter 3.1+** - Framework mobile
- **Provider 6.0** - State management
- **HTTP** - Kết nối API
- **SharedPreferences** - Lưu trữ cục bộ
- **Dart** - Ngôn ngữ lập trình

## 🧪 Đăng Nhập Test

**Email**: `customer@example.com`
**Password**: `password123`

Hoặc tạo tài khoản mới.

## 📁 Cấu Trúc Dự Án

```
lib/
├── main.dart                    # Điểm bắt đầu
├── models/                      # Mô hình dữ liệu
├── screens/                     # Giao diện màn hình
├── services/                    # Kết nối API
├── widgets/                     # Thành phần tái sử dụng
└── utils/                       # Tiện ích
```

## ⚙️ Yêu Cầu

- Laravel API chạy trên `php artisan serve`
- Flutter SDK cài đặt
- Biết IP của máy chủ API

## 🎨 Chủ Đề

- **Màu sắc chính**: Indigo (#6366F1)
- **Màu phụ**: Emerald (#10B981)
- **Tiếng**: Tiếng Việt

## 🔧 Troubleshooting

### Không kết nối được API
1. Kiểm tra Laravel API chạy: `php artisan serve`
2. Kiểm tra IP trong `constants.dart`
3. Kiểm tra firewall port 8000

### Build Failed
```bash
flutter clean
flutter pub get
flutter run
```

## 📦 Build APK

```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

## ✅ Hoàn Thành

- ✅ 10 màn hình đầy đủ
- ✅ Kết nối API hoàn chỉnh
- ✅ Quản lý trạng thái
- ✅ Xác thực người dùng
- ✅ Giỏ hàng
- ✅ Đặt hàng
- ✅ Theo dõi đơn hàng
- ✅ Thanh toán

---

**Sẵn sàng sử dụng! Chỉ cần cập nhật API URL và chạy.**

