import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../model/response_address.dart';
import '../../../provider/provider_setup.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import '../../../widgets/app_button_widgets.dart';
import '../../../widgets/app_input_field.dart';

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  final _addressController = TextEditingController(text: '123 Main St, Cairo');
  final _cityController = TextEditingController(text: 'Cairo');
  String _paymentMethod = 'cash';

  @override
  void dispose() {
    _addressController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (_addressController.text.isEmpty || _cityController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in all address fields'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    final cartState = ref.read(cartProvider);
    final address = Address(
      id: '1',
      title: 'Home',
      fullAddress: _addressController.text,
      city: _cityController.text,
      isDefault: true,
    );

    await ref
        .read(orderProvider.notifier)
        .createOrder(
          items: cartState.items,
          address: address,
          subtotal: cartState.subtotal,
          deliveryFee: cartState.deliveryFee,
        );

    if (mounted) {
      ref.read(cartProvider.notifier).clearCart();
      context.go('/tracking');
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartState = ref.watch(cartProvider);
    final orderState = ref.watch(orderProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              color: AppColors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Delivery Address', style: AppTextStyles.h3),
                  const SizedBox(height: 16),
                  AppInputField(
                    label: 'Full Address',
                    controller: _addressController,
                  ),
                  const SizedBox(height: 16),
                  AppInputField(label: 'City', controller: _cityController),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              color: AppColors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Payment Method', style: AppTextStyles.h3),
                  const SizedBox(height: 16),
                  RadioListTile<String>(
                    title: Row(
                      children: [
                        const Icon(Icons.money, color: AppColors.primary),
                        const SizedBox(width: 12),
                        Text('Cash on Delivery', style: AppTextStyles.body1),
                      ],
                    ),
                    value: 'cash',
                    groupValue: _paymentMethod,
                    onChanged: (value) =>
                        setState(() => _paymentMethod = value!),
                    activeColor: AppColors.primary,
                  ),
                  RadioListTile<String>(
                    title: Row(
                      children: [
                        const Icon(Icons.credit_card, color: AppColors.primary),
                        const SizedBox(width: 12),
                        Text('Credit Card', style: AppTextStyles.body1),
                      ],
                    ),
                    value: 'card',
                    groupValue: _paymentMethod,
                    onChanged: (value) =>
                        setState(() => _paymentMethod = value!),
                    activeColor: AppColors.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              color: AppColors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Order Summary', style: AppTextStyles.h3),
                  const SizedBox(height: 16),
                  ...cartState.items.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              '${item.product.name} x ${item.quantity}',
                              style: AppTextStyles.body1,
                            ),
                          ),
                          Text(
                            '\$${item.totalPrice.toStringAsFixed(2)}',
                            style: AppTextStyles.body1.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Subtotal', style: AppTextStyles.body1),
                      Text(
                        '\$${cartState.subtotal.toStringAsFixed(2)}',
                        style: AppTextStyles.body1,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Delivery Fee', style: AppTextStyles.body1),
                      Text(
                        '\$${cartState.deliveryFee.toStringAsFixed(2)}',
                        style: AppTextStyles.body1,
                      ),
                    ],
                  ),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total', style: AppTextStyles.h3),
                      Text(
                        '\$${cartState.total.toStringAsFixed(2)}',
                        style: AppTextStyles.h3.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: AppButton(
            text: 'Place Order',
            onPressed: _placeOrder,
            isLoading: orderState.isLoading,
          ),
        ),
      ),
    );
  }
}
