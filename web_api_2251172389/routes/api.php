<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

// Auth routes
Route::post('/auth/register', [App\Http\Controllers\AuthController::class, 'register']);
Route::post('/auth/login', [App\Http\Controllers\AuthController::class, 'login']);

// Public product browsing
Route::get('/products', [App\Http\Controllers\ProductController::class, 'index']);
Route::get('/products/{id}', [App\Http\Controllers\ProductController::class, 'show']);
Route::get('/products/search', [App\Http\Controllers\ProductController::class, 'search']);

// Protected routes
Route::middleware('auth:sanctum')->group(function () {
    Route::get('/auth/me', [App\Http\Controllers\AuthController::class, 'me']);

    // Customer routes
    Route::get('/customers', [App\Http\Controllers\CustomerController::class, 'index'])->middleware('admin');
    Route::get('/customers/{id}', [App\Http\Controllers\CustomerController::class, 'show']);
    Route::put('/customers/{id}', [App\Http\Controllers\CustomerController::class, 'update']);
    Route::get('/customers/{id}/orders', [App\Http\Controllers\OrderController::class, 'customerOrders']);

    // Product routes (mutations - admin)
    Route::post('/products', [App\Http\Controllers\ProductController::class, 'store'])->middleware('admin');
    Route::put('/products/{id}', [App\Http\Controllers\ProductController::class, 'update'])->middleware('admin');
    Route::delete('/products/{id}', [App\Http\Controllers\ProductController::class, 'destroy'])->middleware('admin');

    // Order routes
    Route::post('/orders', [App\Http\Controllers\OrderController::class, 'store']);
    Route::get('/orders', [App\Http\Controllers\OrderController::class, 'index'])->middleware('admin');
    Route::get('/orders/{id}', [App\Http\Controllers\OrderController::class, 'show']);
    Route::put('/orders/{id}/status', [App\Http\Controllers\OrderController::class, 'updateStatus']);
    Route::post('/orders/{id}/pay', [App\Http\Controllers\OrderController::class, 'pay']);
});
