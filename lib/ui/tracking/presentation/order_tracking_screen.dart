import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../model/order_status.dart';
import '../../../provider/provider_setup.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import '../../../widgets/app_button_widgets.dart';

class OrderTrackingScreen extends ConsumerStatefulWidget {
  const OrderTrackingScreen({super.key});

  @override
  ConsumerState<OrderTrackingScreen> createState() =>
      _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends ConsumerState<OrderTrackingScreen> {
  @override
  void initState() {
    super.initState();
    _simulateOrderProgress();
  }

  void _simulateOrderProgress() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    final order = ref
        .read(orderProvider)
        .currentOrder;
    if (order != null) {
      ref.read(orderProvider.notifier).updateOrderStatus(
          order.id, OrderStatus.confirmed);

      await Future.delayed(const Duration(seconds: 3));
      if (!mounted) return;
      ref.read(orderProvider.notifier).updateOrderStatus(
          order.id, OrderStatus.preparing);

      await Future.delayed(const Duration(seconds: 4));
      if (!mounted) return;
      ref.read(orderProvider.notifier).updateOrderStatus(
          order.id, OrderStatus.onTheWay);
    }
  }

  @override
  Widget build(BuildContext context) {
    final orderState = ref.watch(orderProvider);
    final order = orderState.currentOrder;

    if (order == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Order Tracking')),
        body: const Center(child: Text('No active order')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Track Order'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            ref.read(orderProvider.notifier).clearCurrentOrder();
            context.go('/home');
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              color: AppColors.primary.withOpacity(0.1),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                        Icons.shopping_bag, size: 48, color: AppColors.white),
                  ),
                  const SizedBox(height: 16),
                  Text('Order #${order.id}', style: AppTextStyles.h3),
                  const SizedBox(height: 8),
                  Text(
                    DateFormat('MMM dd, yyyy - hh:mm a').format(
                        order.createdAt),
                    style: AppTextStyles.body2,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  _buildTrackingStep(
                    icon: Icons.check_circle,
                    title: 'Order Placed',
                    subtitle: 'We have received your order',
                    isCompleted: true,
                    isActive: order.status == OrderStatus.pending,
                  ),
                  _buildTrackingLine(isCompleted: order.status.index >
                      OrderStatus.pending.index),
                  _buildTrackingStep(
                    icon: Icons.verified,
                    title: 'Order Confirmed',
                    subtitle: 'Your order has been confirmed',
                    isCompleted: order.status.index >
                        OrderStatus.confirmed.index,
                    isActive: order.status == OrderStatus.confirmed,
                  ),
                  _buildTrackingLine(isCompleted: order.status.index >
                      OrderStatus.confirmed.index),
                  _buildTrackingStep(
                    icon: Icons.restaurant,
                    title: 'Preparing',
                    subtitle: 'We are preparing your order',
                    isCompleted: order.status.index >
                        OrderStatus.preparing.index,
                    isActive: order.status == OrderStatus.preparing,
                  ),
                  _buildTrackingLine(isCompleted: order.status.index >
                      OrderStatus.preparing.index),
                  _buildTrackingStep(
                    icon: Icons.delivery_dining,
                    title: 'On the Way',
                    subtitle: order.estimatedTime ?? 'Driver is on the way',
                    isCompleted: order.status.index >
                        OrderStatus.onTheWay.index,
                    isActive: order.status == OrderStatus.onTheWay,
                  ),
                  _buildTrackingLine(
                      isCompleted: order.status == OrderStatus.delivered),
                  _buildTrackingStep(
                    icon: Icons.done_all,
                    title: 'Delivered',
                    subtitle: 'Your order has been delivered',
                    isCompleted: order.status == OrderStatus.delivered,
                    isActive: false,
                  ),
                ],
              ),
            ),
            if (order.status == OrderStatus.onTheWay &&
                order.driverName != null)
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.person, color: AppColors.primary),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(order.driverName!, style: AppTextStyles.body1
                              .copyWith(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text('Your Delivery Driver',
                              style: AppTextStyles.caption),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.phone, color: AppColors.primary),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AppButton(
                text: order.status == OrderStatus.delivered
                    ? 'Back to Home'
                    : 'View Order Details',
                onPressed: () {
                  if (order.status == OrderStatus.delivered) {
                    ref.read(orderProvider.notifier).clearCurrentOrder();
                    context.go('/home');
                  }
                },
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackingStep({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isCompleted,
    required bool isActive,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isCompleted || isActive ? AppColors.primary : Colors
                .grey[300],
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: AppColors.white,
            size: 24,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.body1.copyWith(
                  fontWeight: isActive ? FontWeight.bold : FontWeight.w600,
                  color: isCompleted || isActive
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: AppTextStyles.body2.copyWith(
                  color: isCompleted || isActive
                      ? AppColors.textSecondary
                      : Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTrackingLine({required bool isCompleted}) {
    return Padding(
      padding: const EdgeInsets.only(left: 23),
      child: Container(
        width: 2,
        height: 40,
        color: isCompleted ? AppColors.primary : Colors.grey[300],
      ),
    );
  }
}