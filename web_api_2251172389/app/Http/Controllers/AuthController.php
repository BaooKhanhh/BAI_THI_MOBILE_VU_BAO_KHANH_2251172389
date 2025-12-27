<?php

namespace App\Http\Controllers;

use App\Models\Customer;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;

class AuthController extends Controller
{
    /**
     * Register a new customer
     * POST /api/auth/register
     */
    public function register(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'email' => 'required|email|unique:customers,email',
            'password' => 'required|min:6',
            'full_name' => 'required|string|max:255',
            'phone_number' => 'nullable|string|max:20',
            'address' => 'nullable|string',
            'city' => 'nullable|string|max:100',
            'postal_code' => 'nullable|string|max:20',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors' => $validator->errors()
            ], 422);
        }

        $customer = Customer::create([
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'full_name' => $request->full_name,
            'phone_number' => $request->phone_number,
            'address' => $request->address,
            'city' => $request->city,
            'postal_code' => $request->postal_code,
            'is_active' => true,
        ]);

        $token = $customer->createToken('auth_token')->plainTextToken;

        return response()->json([
            'success' => true,
            'message' => 'Customer registered successfully',
            'data' => [
                'token' => $token,
                'customer' => [
                    'id' => $customer->id,
                    'email' => $customer->email,
                    'full_name' => $customer->full_name ?? '',
                    'phone_number' => $customer->phone_number ?? '',
                    'address' => $customer->address ?? '',
                    'city' => $customer->city ?? '',
                    'postal_code' => $customer->postal_code ?? '',
                    'is_active' => $customer->is_active,
                    'created_at' => $customer->created_at,
                    'updated_at' => $customer->updated_at,
                ],
                'student_id' => '2251172389'
            ]
        ], 201);
    }

    /**
     * Login customer
     * POST /api/auth/login
     */
    public function login(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'email' => 'required|email',
            'password' => 'required',
        ]);

        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation error',
                'errors' => $validator->errors()
            ], 422);
        }

        $customer = Customer::where('email', $request->email)->first();

        if (!$customer || !Hash::check($request->password, $customer->password)) {
            return response()->json([
                'success' => false,
                'message' => 'Invalid credentials'
            ], 401);
        }

        if (!$customer->is_active) {
            return response()->json([
                'success' => false,
                'message' => 'Account is inactive'
            ], 403);
        }

        $token = $customer->createToken('auth_token')->plainTextToken;

        return response()->json([
            'success' => true,
            'message' => 'Login successful',
            'data' => [
                'token' => $token,
                'customer' => [
                    'id' => $customer->id,
                    'email' => $customer->email,
                    'full_name' => $customer->full_name ?? '',
                    'phone_number' => $customer->phone_number ?? '',
                    'address' => $customer->address ?? '',
                    'city' => $customer->city ?? '',
                    'postal_code' => $customer->postal_code ?? '',
                    'is_active' => $customer->is_active,
                    'created_at' => $customer->created_at,
                    'updated_at' => $customer->updated_at,
                ],
                'student_id' => '2251172389'
            ]
        ]);
    }

    /**
     * Get current authenticated customer
     * GET /api/auth/me
     */
    public function me(Request $request)
    {
        return response()->json([
            'success' => true,
            'data' => $request->user()
        ]);
    }
}
