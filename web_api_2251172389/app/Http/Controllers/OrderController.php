<?php

namespace App\Http\Controllers;

use App\Models\Order;
use App\Models\OrderItem;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\DB;

class OrderController extends Controller
{
    /**
     * Create new order
     * POST /api/orders
     */
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'items' => 'required|array|min:1',
            'items.*.product_id' => 'required|exists:products,id',
            'items.*.quantity' => 'required|integer|min:1',
            'shipping_address' => 'required|string',
            'payment_method' => 'required|in:cash,card,bank_transfer',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors' => $validator->errors()
            ], 422);
        }

        try {
            DB::beginTransaction();

            $customer = $request->user();
            $subtotal = 0;
            $items = [];

            // Validate stock and calculate subtotal
            foreach ($request->items as $item) {
                $product = Product::lockForUpdate()->find($item['product_id']);

                if (!$product) {
                    throw new \Exception("Product with ID {$item['product_id']} not found");
                }

                if (!$product->is_available) {
                    throw new \Exception("Product '{$product->name}' is not available");
                }

                if ($product->stock < $item['quantity']) {
                    throw new \Exception("Insufficient stock for product '{$product->name}'. Available: {$product->stock}");
                }

                $itemTotal = $product->price * $item['quantity'];
                $subtotal += $itemTotal;

                $items[] = [
                    'product' => $product,
                    'quantity' => $item['quantity'],
                    'price' => $product->price
                ];
            }

            // Generate order number
            $orderNumber = 'ORD-' . date('Ymd') . '-' . str_pad(Order::whereDate('created_at', today())->count() + 1, 3, '0', STR_PAD_LEFT);

            // Create order
            $shippingFee = 30000;
            $total = $subtotal + $shippingFee;

            $order = Order::create([
                'customer_id' => $customer->id,
                'order_number' => $orderNumber,
                'subtotal' => $subtotal,
                'shipping_fee' => $shippingFee,
                'total' => $total,
                'order_date' => now(),
                'shipping_address' => $request->shipping_address,
                'status' => 'pending',
                'payment_method' => $request->payment_method,
                'payment_status' => 'pending',
                'notes' => $request->notes ?? null,
            ]);

            // Create order items and reduce stock
            foreach ($items as $item) {
                OrderItem::create([
                    'order_id' => $order->id,
                    'product_id' => $item['product']->id,
                    'quantity' => $item['quantity'],
                    'price' => $item['price'],
                ]);

                // Reduce stock
                $item['product']->stock -= $item['quantity'];
                $item['product']->save();
            }

            DB::commit();

            // Load relationships
            $order->load(['orderItems.product', 'customer']);

            return response()->json([
                'success' => true,
                'message' => 'Order created successfully',
                'data' => $order
            ], 201);

        } catch (\Exception $e) {
            DB::rollBack();

            return response()->json([
                'success' => false,
                'message' => $e->getMessage()
            ], 400);
        }
    }

    /**
     * Get order by ID
     * GET /api/orders/:id
     */
    public function show(Request $request, $id)
    {
        $order = Order::with(['orderItems.product', 'customer'])->find($id);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found'
            ], 404);
        }

        // Check if user owns this order or is admin
        if ($request->user()->id != $order->customer_id && !$this->isAdmin($request)) {
            return response()->json([
                'success' => false,
                'message' => 'Forbidden'
            ], 403);
        }

        return response()->json([
            'success' => true,
            'data' => $order
        ]);
    }

    /**
     * Get orders with filters (Admin)
     * GET /api/orders
     */
    public function index(Request $request)
    {
        $query = Order::with(['orderItems.product', 'customer']);

        // Filter by status
        if ($request->has('status') && $request->status) {
            $query->where('status', $request->status);
        }

        $orders = $query->latest()->paginate(15);

        return response()->json([
            'success' => true,
            'data' => $orders
        ]);
    }

    /**
     * Get customer orders
     * GET /api/customers/:id/orders
     */
    public function customerOrders(Request $request, $id)
    {
        if ($request->user()->id != (int)$id && !$this->isAdmin($request)) {
            return response()->json([
                'success' => false,
                'message' => 'Forbidden'
            ], 403);
        }

        $query = Order::with(['orderItems.product'])
            ->where('customer_id', $id);

        // Filter by status
        if ($request->has('status') && $request->status) {
            $query->where('status', $request->status);
        }

        $orders = $query->latest()->paginate(15);

        return response()->json([
            'success' => true,
            'data' => $orders
        ]);
    }

    /**
     * Update order status
     * PUT /api/orders/:id/status
     */
    public function updateStatus(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            'status' => 'required|in:pending,confirmed,processing,shipped,delivered,cancelled',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors' => $validator->errors()
            ], 422);
        }

        $order = Order::with('orderItems.product')->find($id);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found'
            ], 404);
        }

        $user = $request->user();
        $isAdmin = $this->isAdmin($request);

        // Authorization: admin can do all; customer can update only own order, and can cancel own.
        if (!$isAdmin && $user->id != $order->customer_id) {
            return response()->json([
                'success' => false,
                'message' => 'Forbidden'
            ], 403);
        }

        if (!$isAdmin && $request->status !== 'cancelled' && $user->id == $order->customer_id) {
            return response()->json([
                'success' => false,
                'message' => 'Only admin can update status except cancelling own order'
            ], 403);
        }

        try {
            DB::beginTransaction();

            $oldStatus = $order->status;
            $order->status = $request->status;

            // If cancelling order, restore stock
            if ($request->status === 'cancelled' && $oldStatus !== 'cancelled') {
                foreach ($order->orderItems as $item) {
                    $product = Product::find($item->product_id);
                    if ($product) {
                        $product->stock += $item->quantity;
                        $product->save();
                    }
                }
            }

            $order->save();

            DB::commit();

            $order->load(['orderItems.product', 'customer']);

            return response()->json([
                'success' => true,
                'message' => 'Order status updated successfully',
                'data' => $order
            ]);

        } catch (\Exception $e) {
            DB::rollBack();

            return response()->json([
                'success' => false,
                'message' => $e->getMessage()
            ], 400);
        }
    }

    /**
     * Pay for order
     * POST /api/orders/:id/pay
     */
    public function pay(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            'payment_method' => 'required|in:cash,card,bank_transfer',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors' => $validator->errors()
            ], 422);
        }

        $order = Order::find($id);

        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found'
            ], 404);
        }

        // Check if user owns this order
        if ($request->user()->id != $order->customer_id) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized'
            ], 403);
        }

        // Simulate card payment validation
        if ($request->payment_method === 'card') {
            // Validate card (simulated)
            // In production, integrate with payment gateway
        }

        $order->payment_method = $request->payment_method;
        $order->payment_status = 'paid';
        $order->status = 'confirmed';
        $order->save();

        return response()->json([
            'success' => true,
            'message' => 'Payment successful',
            'data' => $order
        ]);
    }

    private function isAdmin(Request $request): bool
    {
        return (bool) ($request->user()->is_admin ?? false);
    }
}
