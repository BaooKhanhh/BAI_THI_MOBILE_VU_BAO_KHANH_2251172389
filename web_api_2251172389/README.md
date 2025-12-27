# Online Store API (Laravel 11)

**MSSV:** 2251172389  
**Database:** db_exam_2251172389  
**Framework:** Laravel 11.47.0  
**Date:** 27/12/2025

---

## Quick start

```bash
composer install --no-dev --prefer-dist
cp .env.example .env
php create_db.php
php artisan key:generate
php artisan migrate --seed   # Seeder có sẵn, có thể bỏ qua nếu không muốn nạp demo
php artisan serve
```

- API base URL: http://localhost:8000
- Docs: [API_DOCUMENTATION.md](API_DOCUMENTATION.md)
- Demo accounts (seeded): customer1@example.com ... customer5@example.com / Password123 (customer1 là admin)
- Login response kèm `student_id: 2251172389` theo yêu cầu đề.

## Project notes

- Auth: Sanctum bearer token từ `/api/auth/login`.
- Migrations: customers (+is_admin), products, orders, order_items, personal_access_tokens.
- Seeder: idempotent, nạp 5 customers, 15 products, 8 orders; customer1 là admin.
- Orders: tạo/hủy dùng transaction, giảm/tăng stock đúng yêu cầu.

## Folder highlights

- app/Http/Controllers: Auth, Customer, Product, Order controllers.
- app/Models: Customer, Product, Order, OrderItem.
- routes/api.php: định tuyến REST + middleware `auth:sanctum` và `admin`.
- database/seeders/DatabaseSeeder.php: dữ liệu mẫu.
