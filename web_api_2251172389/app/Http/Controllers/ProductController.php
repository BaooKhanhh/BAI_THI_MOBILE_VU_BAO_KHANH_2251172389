<?php

namespace App\Http\Controllers;

use App\Models\Product;
use App\Models\OrderItem;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\DB;

class ProductController extends Controller
{
    /**
     * Get all products with filters
     * GET /api/products
     */
    public function index(Request $request)
    {
        $query = Product::query();

        // Search
        if ($request->has('search') && $request->search) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                  ->orWhere('description', 'like', "%{$search}%")
                  ->orWhere('brand', 'like', "%{$search}%");
            });
        }

        // Filter by category
        if ($request->has('category') && $request->category) {
            $query->where('category', $request->category);
        }

        // Filter by price range
        if ($request->has('min_price')) {
            $query->where('price', '>=', $request->min_price);
        }

        if ($request->has('max_price')) {
            $query->where('price', '<=', $request->max_price);
        }

        // Filter available only
        if ($request->has('available_only') && $request->available_only == 'true') {
            $query->where('is_available', true)->where('stock', '>', 0);
        }

        // Pagination
        $products = $query->paginate(10);

        // Biến mọi field số thành string (nuclear option)
        $customData = collect($products->items())->map(function ($item) {
            return [
                'id' => (string)$item->id,
                'name' => (string)$item->name,
                'description' => (string)($item->description ?? ''),
                'price' => (string)((int)$item->price),
                'category' => (string)$item->category,
                'brand' => (string)($item->brand ?? ''),
                'stock' => (string)$item->stock,
                'rating' => (string)$item->rating,
                'review_count' => (string)$item->review_count,
                'image_url' => (string)($item->image_url ?? ''),
                'is_available' => $item->is_available ? true : false,
                'created_at' => (string)$item->created_at,
                'updated_at' => (string)$item->updated_at,
            ];
        })->values();

        return response()->json([
            'success' => true,
            'data' => $customData,
            'pagination' => [
                'total' => (string)$products->total(),
                'per_page' => (string)$products->perPage(),
                'current_page' => (string)$products->currentPage(),
                'last_page' => (string)$products->lastPage(),
            ],
        ]);
    }

    /**
     * Get product by ID
     * GET /api/products/:id
     */
    public function show($id)
    {
        $product = Product::find($id);

        if (!$product) {
            return response()->json([
                'success' => false,
                'message' => 'Product not found'
            ], 404);
        }

        return response()->json([
            'success' => true,
            'data' => $product
        ]);
    }

    /**
     * Create new product (Admin only)
     * POST /api/products
     */
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name' => 'required|string|max:255',
            'description' => 'nullable|string',
            'price' => 'required|numeric|min:0',
            'category' => 'required|in:Electronics,Clothing,Food,Books,Toys',
            'brand' => 'nullable|string|max:255',
            'stock' => 'integer|min:0',
            'image_url' => 'nullable|url',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors' => $validator->errors()
            ], 422);
        }

        $product = Product::create($request->all());

        return response()->json([
            'success' => true,
            'message' => 'Product created successfully',
            'data' => $product
        ], 201);
    }

    /**
     * Update product (Admin only)
     * PUT /api/products/:id
     */
    public function update(Request $request, $id)
    {
        $product = Product::find($id);

        if (!$product) {
            return response()->json([
                'success' => false,
                'message' => 'Product not found'
            ], 404);
        }

        $validator = Validator::make($request->all(), [
            'name' => 'string|max:255',
            'description' => 'nullable|string',
            'price' => 'numeric|min:0',
            'category' => 'in:Electronics,Clothing,Food,Books,Toys',
            'brand' => 'nullable|string|max:255',
            'stock' => 'integer|min:0',
            'image_url' => 'nullable|url',
            'is_available' => 'boolean',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors' => $validator->errors()
            ], 422);
        }

        $product->update($request->all());

        return response()->json([
            'success' => true,
            'message' => 'Product updated successfully',
            'data' => $product
        ]);
    }

    /**
     * Delete product (Admin only)
     * DELETE /api/products/:id
     */
    public function destroy($id)
    {
        $product = Product::find($id);

        if (!$product) {
            return response()->json([
                'success' => false,
                'message' => 'Product not found'
            ], 404);
        }

        // Check if product is in any pending orders
        $hasOrders = OrderItem::whereHas('order', function($query) {
            $query->whereNotIn('status', ['delivered', 'cancelled']);
        })->where('product_id', $id)->exists();

        if ($hasOrders) {
            return response()->json([
                'success' => false,
                'message' => 'Cannot delete product. It has active orders.'
            ], 400);
        }

        $product->delete();

        return response()->json([
            'success' => true,
            'message' => 'Product deleted successfully'
        ]);
    }

    /**
     * Search products
     * GET /api/products/search
     */
    public function search(Request $request)
    {
        return $this->index($request);
    }
}
