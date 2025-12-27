<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use App\Models\Customer;
use App\Models\Product;
use App\Models\Order;
use App\Models\OrderItem;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        DB::statement('SET FOREIGN_KEY_CHECKS=0');
        OrderItem::truncate();
        Order::truncate();
        Product::truncate();
        Customer::truncate();
        DB::statement('SET FOREIGN_KEY_CHECKS=1');

        $password = Hash::make('Password123');

        $customers = [
            ['email' => 'customer1@example.com', 'password' => $password, 'full_name' => 'Nguyễn Văn A', 'phone_number' => '0901234567', 'address' => '123 Đường ABC', 'city' => 'Hà Nội', 'postal_code' => '100000', 'is_active' => true, 'is_admin' => true],
            ['email' => 'customer2@example.com', 'password' => $password, 'full_name' => 'Trần Thị B', 'phone_number' => '0912345678', 'address' => '456 Đường XYZ', 'city' => 'Hồ Chí Minh', 'postal_code' => '700000', 'is_active' => true, 'is_admin' => false],
            ['email' => 'customer3@example.com', 'password' => $password, 'full_name' => 'Lê Văn C', 'phone_number' => '0923456789', 'address' => '789 Đường DEF', 'city' => 'Đà Nẵng', 'postal_code' => '550000', 'is_active' => true, 'is_admin' => false],
            ['email' => 'customer4@example.com', 'password' => $password, 'full_name' => 'Phạm Thị D', 'phone_number' => '0934567890', 'address' => '321 Đường GHI', 'city' => 'Hải Phòng', 'postal_code' => '180000', 'is_active' => true, 'is_admin' => false],
            ['email' => 'customer5@example.com', 'password' => $password, 'full_name' => 'Hoàng Văn E', 'phone_number' => '0945678901', 'address' => '654 Đường JKL', 'city' => 'Cần Thơ', 'postal_code' => '900000', 'is_active' => true, 'is_admin' => false],
        ];

        foreach ($customers as $customerData) {
            Customer::create($customerData);
        }

        $products = [
            ['name' => 'iPhone 15 Pro', 'description' => 'Latest iPhone model', 'price' => 25000000, 'category' => 'Electronics', 'brand' => 'Apple', 'stock' => 50, 'image_url' => 'https://example.com/iphone15.jpg', 'rating' => 4.8, 'review_count' => 150],
            ['name' => 'Samsung Galaxy S24', 'description' => 'Premium Android phone', 'price' => 22000000, 'category' => 'Electronics', 'brand' => 'Samsung', 'stock' => 40, 'image_url' => 'https://example.com/galaxys24.jpg', 'rating' => 4.7, 'review_count' => 120],
            ['name' => 'MacBook Pro M3', 'description' => 'Powerful laptop', 'price' => 45000000, 'category' => 'Electronics', 'brand' => 'Apple', 'stock' => 30, 'image_url' => 'https://example.com/macbook.jpg', 'rating' => 4.9, 'review_count' => 80],
            ['name' => 'Dell XPS 15', 'description' => 'Business laptop', 'price' => 35000000, 'category' => 'Electronics', 'brand' => 'Dell', 'stock' => 25, 'image_url' => 'https://example.com/dellxps.jpg', 'rating' => 4.6, 'review_count' => 90],
            ['name' => 'Sony WH-1000XM5', 'description' => 'Noise cancelling headphones', 'price' => 8000000, 'category' => 'Electronics', 'brand' => 'Sony', 'stock' => 100, 'image_url' => 'https://example.com/sony.jpg', 'rating' => 4.8, 'review_count' => 200],
            ['name' => 'Nike Air Max', 'description' => 'Running shoes', 'price' => 3500000, 'category' => 'Clothing', 'brand' => 'Nike', 'stock' => 80, 'image_url' => 'https://example.com/nike.jpg', 'rating' => 4.5, 'review_count' => 100],
            ['name' => 'Adidas Ultraboost', 'description' => 'Comfort shoes', 'price' => 4000000, 'category' => 'Clothing', 'brand' => 'Adidas', 'stock' => 70, 'image_url' => 'https://example.com/adidas.jpg', 'rating' => 4.6, 'review_count' => 110],
            ['name' => 'Uniqlo T-Shirt', 'description' => 'Cotton t-shirt', 'price' => 200000, 'category' => 'Clothing', 'brand' => 'Uniqlo', 'stock' => 200, 'image_url' => 'https://example.com/uniqlo.jpg', 'rating' => 4.3, 'review_count' => 300],
            ['name' => "Levi's Jeans", 'description' => 'Classic jeans', 'price' => 1500000, 'category' => 'Clothing', 'brand' => "Levi's", 'stock' => 150, 'image_url' => 'https://example.com/levis.jpg', 'rating' => 4.4, 'review_count' => 180],
            ['name' => 'Organic Coffee', 'description' => 'Premium coffee beans', 'price' => 250000, 'category' => 'Food', 'brand' => 'Local Farm', 'stock' => 500, 'image_url' => 'https://example.com/coffee.jpg', 'rating' => 4.7, 'review_count' => 250],
            ['name' => 'Green Tea Set', 'description' => 'Premium tea', 'price' => 350000, 'category' => 'Food', 'brand' => 'Tea Master', 'stock' => 300, 'image_url' => 'https://example.com/tea.jpg', 'rating' => 4.6, 'review_count' => 160],
            ['name' => 'The Clean Code', 'description' => 'Programming book', 'price' => 500000, 'category' => 'Books', 'brand' => "O'Reilly", 'stock' => 100, 'image_url' => 'https://example.com/cleancode.jpg', 'rating' => 4.9, 'review_count' => 500],
            ['name' => 'Design Patterns', 'description' => 'Software design book', 'price' => 600000, 'category' => 'Books', 'brand' => 'Addison-Wesley', 'stock' => 80, 'image_url' => 'https://example.com/patterns.jpg', 'rating' => 4.8, 'review_count' => 400],
            ['name' => 'LEGO Star Wars', 'description' => 'Building toy set', 'price' => 2500000, 'category' => 'Toys', 'brand' => 'LEGO', 'stock' => 50, 'image_url' => 'https://example.com/lego.jpg', 'rating' => 4.9, 'review_count' => 350],
            ['name' => 'Hot Wheels Set', 'description' => 'Car toy collection', 'price' => 800000, 'category' => 'Toys', 'brand' => 'Mattel', 'stock' => 120, 'image_url' => 'https://example.com/hotwheels.jpg', 'rating' => 4.4, 'review_count' => 220],
        ];

        foreach ($products as $productData) {
            Product::create($productData);
        }

        $orders = [
            [
                'customer_id' => 1,
                'order_number' => 'ORD-20241201-001',
                'subtotal' => 25200000,
                'shipping_fee' => 30000,
                'total' => 25230000,
                'order_date' => now(),
                'shipping_address' => '123 Đường ABC, Hà Nội',
                'status' => 'delivered',
                'payment_method' => 'card',
                'payment_status' => 'paid',
                'items' => [
                    ['product_id' => 1, 'quantity' => 1, 'price' => 25000000],
                    ['product_id' => 8, 'quantity' => 1, 'price' => 200000],
                ]
            ],
            [
                'customer_id' => 2,
                'order_number' => 'ORD-20241202-002',
                'subtotal' => 45000000,
                'shipping_fee' => 30000,
                'total' => 45030000,
                'order_date' => now(),
                'shipping_address' => '456 Đường XYZ, Hồ Chí Minh',
                'status' => 'shipped',
                'payment_method' => 'bank_transfer',
                'payment_status' => 'paid',
                'items' => [
                    ['product_id' => 3, 'quantity' => 1, 'price' => 45000000],
                ]
            ],
            [
                'customer_id' => 3,
                'order_number' => 'ORD-20241203-003',
                'subtotal' => 11500000,
                'shipping_fee' => 30000,
                'total' => 11530000,
                'order_date' => now(),
                'shipping_address' => '789 Đường DEF, Đà Nẵng',
                'status' => 'processing',
                'payment_method' => 'cash',
                'payment_status' => 'pending',
                'items' => [
                    ['product_id' => 5, 'quantity' => 1, 'price' => 8000000],
                    ['product_id' => 6, 'quantity' => 1, 'price' => 3500000],
                ]
            ],
            [
                'customer_id' => 1,
                'order_number' => 'ORD-20241204-004',
                'subtotal' => 1100000,
                'shipping_fee' => 30000,
                'total' => 1130000,
                'order_date' => now(),
                'shipping_address' => '123 Đường ABC, Hà Nội',
                'status' => 'confirmed',
                'payment_method' => 'card',
                'payment_status' => 'paid',
                'items' => [
                    ['product_id' => 12, 'quantity' => 1, 'price' => 500000],
                    ['product_id' => 13, 'quantity' => 1, 'price' => 600000],
                ]
            ],
            [
                'customer_id' => 4,
                'order_number' => 'ORD-20241205-005',
                'subtotal' => 3300000,
                'shipping_fee' => 30000,
                'total' => 3330000,
                'order_date' => now(),
                'shipping_address' => '321 Đường GHI, Hải Phòng',
                'status' => 'pending',
                'payment_method' => 'bank_transfer',
                'payment_status' => 'pending',
                'items' => [
                    ['product_id' => 14, 'quantity' => 1, 'price' => 2500000],
                    ['product_id' => 15, 'quantity' => 1, 'price' => 800000],
                ]
            ],
            [
                'customer_id' => 5,
                'order_number' => 'ORD-20241206-006',
                'subtotal' => 600000,
                'shipping_fee' => 30000,
                'total' => 630000,
                'order_date' => now(),
                'shipping_address' => '654 Đường JKL, Cần Thơ',
                'status' => 'delivered',
                'payment_method' => 'cash',
                'payment_status' => 'paid',
                'items' => [
                    ['product_id' => 10, 'quantity' => 2, 'price' => 250000],
                    ['product_id' => 8, 'quantity' => 1, 'price' => 200000],
                ]
            ],
            [
                'customer_id' => 2,
                'order_number' => 'ORD-20241207-007',
                'subtotal' => 22000000,
                'shipping_fee' => 30000,
                'total' => 22030000,
                'order_date' => now(),
                'shipping_address' => '456 Đường XYZ, Hồ Chí Minh',
                'status' => 'cancelled',
                'payment_method' => 'card',
                'payment_status' => 'failed',
                'items' => [
                    ['product_id' => 2, 'quantity' => 1, 'price' => 22000000],
                ]
            ],
            [
                'customer_id' => 3,
                'order_number' => 'ORD-20241208-008',
                'subtotal' => 7500000,
                'shipping_fee' => 30000,
                'total' => 7530000,
                'order_date' => now(),
                'shipping_address' => '789 Đường DEF, Đà Nẵng',
                'status' => 'shipped',
                'payment_method' => 'bank_transfer',
                'payment_status' => 'paid',
                'items' => [
                    ['product_id' => 6, 'quantity' => 1, 'price' => 3500000],
                    ['product_id' => 7, 'quantity' => 1, 'price' => 4000000],
                ]
            ],
        ];

        foreach ($orders as $orderData) {
            $items = $orderData['items'];
            unset($orderData['items']);

            $order = Order::create($orderData);

            foreach ($items as $item) {
                OrderItem::create([
                    'order_id' => $order->id,
                    'product_id' => $item['product_id'],
                    'quantity' => $item['quantity'],
                    'price' => $item['price'],
                ]);

                if ($orderData['status'] !== 'cancelled') {
                    $product = Product::find($item['product_id']);
                    $product->stock -= $item['quantity'];
                    $product->save();
                }
            }
        }
    }
}
