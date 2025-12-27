import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/index.dart';
import '../utils/app_theme.dart';
import '../utils/constants.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  late TextEditingController _addressController;
  String _selectedPaymentMethod = 'cash';
  bool _isLoading = false;
  String? _error;
  late OrderService _orderService;

  @override
  void initState() {
    super.initState();
    _addressController = TextEditingController();
    final authService = AuthService();
    _orderService = OrderService(authService: authService);

    // Auto-fill with customer address if available
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    if (authProvider.customer?.address != null) {
      _addressController.text = authProvider.customer!.address!;
    }
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (_addressController.text.isEmpty) {
      setState(() => _error = 'Vui lòng nhập địa chỉ giao hàng');
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final cartProvider = Provider.of<CartProvider>(context, listen: false);

      if (cartProvider.items.isEmpty) {
        throw Exception('Giỏ hàng trống');
      }

      final order = await _orderService.createOrder(
        items: cartProvider.getOrderItems(),
        shippingAddress: _addressController.text,
        paymentMethod: _selectedPaymentMethod,
      );

      if (mounted) {
        cartProvider.clear();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Đặt hàng thành công!')));

        Navigator.of(
          context,
        ).pushReplacementNamed('/order-detail', arguments: order.id);
      }
    } catch (e) {
      setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final cartProvider = Provider.of<CartProvider>(context, listen: false);
        if (cartProvider.items.isNotEmpty) {
          return true;
        }
        return false;
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Thanh toán')),
        body: Consumer<CartProvider>(
          builder: (context, cartProvider, _) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Order Items Summary
                  Text(
                    'Đơn hàng của bạn',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  ...cartProvider.items.map((item) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              '${item.productName} x${item.quantity}',
                              style: Theme.of(context).textTheme.bodyMedium,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            CurrencyFormatter.formatCurrency(item.totalPrice),
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    );
                  }),
                  Divider(color: Colors.grey[300]),
                  const SizedBox(height: 12),
                  // Shipping Address
                  Text(
                    'Địa chỉ giao hàng',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _addressController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'Nhập địa chỉ giao hàng đầy đủ',
                      prefixIcon: const Icon(Icons.location_on_outlined),
                      errorText: _error != null ? '' : null,
                    ),
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red[200]!),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline, color: Colors.red[600]),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _error!,
                              style: TextStyle(
                                color: Colors.red[600],
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  // Payment Method
                  Text(
                    'Phương thức thanh toán',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 12),
                  ...AppConstants.paymentMethods.map((method) {
                    const methodLabels = {
                      'cash': 'Tiền mặt',
                      'card': 'Thẻ tín dụng',
                      'bank_transfer': 'Chuyển khoản ngân hàng',
                    };
                    return RadioListTile<String>(
                      title: Text(methodLabels[method] ?? method),
                      value: method,
                      groupValue: _selectedPaymentMethod,
                      onChanged: (value) {
                        setState(() => _selectedPaymentMethod = value!);
                      },
                      contentPadding: EdgeInsets.zero,
                    );
                  }),
                  const SizedBox(height: 24),
                  // Summary
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Tạm tính:',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              Text(
                                CurrencyFormatter.formatCurrency(
                                  cartProvider.subtotal,
                                ),
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Phí vận chuyển:',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              Text(
                                CurrencyFormatter.formatCurrency(
                                  cartProvider.shippingFee,
                                ),
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Divider(color: Colors.grey[300]),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Tổng cộng:',
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineSmall,
                              ),
                              Text(
                                CurrencyFormatter.formatCurrency(
                                  cartProvider.total,
                                ),
                                style: Theme.of(context).textTheme.headlineSmall
                                    ?.copyWith(
                                      color: const Color(0xFF6366F1),
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _placeOrder,
                      child: _isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                                strokeWidth: 2,
                              ),
                            )
                          : const Text('Đặt hàng'),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
