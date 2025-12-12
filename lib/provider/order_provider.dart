import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../model/cart_item.dart';
import '../model/order_status.dart';
import '../model/response_address.dart';
import '../model/response_order.dart';

class OrderState {
  final List<Order> orders;
  final Order? currentOrder;
  final bool isLoading;
  final String? error;

  const OrderState({
    this.orders = const [],
    this.currentOrder,
    this.isLoading = false,
    this.error,
  });

  OrderState copyWith({
    List<Order>? orders,
    Order? currentOrder,
    bool? isLoading,
    String? error,
  }) {
    return OrderState(
      orders: orders ?? this.orders,
      currentOrder: currentOrder ?? this.currentOrder,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

class OrderNotifier extends StateNotifier<OrderState> {
  OrderNotifier() : super(const OrderState());

  Future<void> createOrder({
    required List<CartItem> items,
    required Address address,
    required double subtotal,
    required double deliveryFee,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await Future.delayed(const Duration(seconds: 2));

      final order = Order(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: '1',
        items: items,
        subtotal: subtotal,
        deliveryFee: deliveryFee,
        total: subtotal + deliveryFee,
        address: address,
        status: OrderStatus.pending,
        createdAt: DateTime.now(),
        estimatedTime: '30-45 min',
      );

      state = state.copyWith(
        currentOrder: order,
        orders: [order, ...state.orders],
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void updateOrderStatus(String orderId, OrderStatus status) {
    if (state.currentOrder?.id == orderId) {
      final updatedOrder = Order(
        id: state.currentOrder!.id,
        userId: state.currentOrder!.userId,
        items: state.currentOrder!.items,
        subtotal: state.currentOrder!.subtotal,
        deliveryFee: state.currentOrder!.deliveryFee,
        total: state.currentOrder!.total,
        address: state.currentOrder!.address,
        status: status,
        createdAt: state.currentOrder!.createdAt,
        estimatedTime: state.currentOrder!.estimatedTime,
        driverName: status.index >= OrderStatus.onTheWay.index
            ? 'Mohamed Ali'
            : null,
        driverPhone: status.index >= OrderStatus.onTheWay.index
            ? '+20123456789'
            : null,
      );
      state = state.copyWith(currentOrder: updatedOrder);
    }
  }

  void clearCurrentOrder() {
    state = state.copyWith(currentOrder: null);
  }

  void loadMockOrders() {
    final mockOrders = [
      Order(
        id: '1',
        userId: '1',
        items: const [],
        subtotal: 45.99,
        deliveryFee: 5.0,
        total: 50.99,
        address: const Address(
          id: '1',
          title: 'Home',
          fullAddress: '123 Main St, Cairo',
          city: 'Cairo',
        ),
        status: OrderStatus.delivered,
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Order(
        id: '2',
        userId: '1',
        items: const [],
        subtotal: 32.50,
        deliveryFee: 5.0,
        total: 37.50,
        address: const Address(
          id: '1',
          title: 'Home',
          fullAddress: '123 Main St, Cairo',
          city: 'Cairo',
        ),
        status: OrderStatus.delivered,
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
    ];

    state = state.copyWith(orders: mockOrders);
  }
}
