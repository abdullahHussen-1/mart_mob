import 'package:equatable/equatable.dart';
import 'package:mart_mob/model/response_address.dart';
import 'package:mart_mob/model/response_product.dart';

import 'cart_item.dart';
import 'order_status.dart';

class Order extends Equatable {
  final String id;
  final String userId;
  final List<CartItem> items;
  final double subtotal;
  final double deliveryFee;
  final double total;
  final Address address;
  final OrderStatus status;
  final DateTime createdAt;
  final String? estimatedTime;
  final String? driverName;
  final String? driverPhone;

  const Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.total,
    required this.address,
    required this.status,
    required this.createdAt,
    this.estimatedTime,
    this.driverName,
    this.driverPhone,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'].toString(),
      userId: json['user_id'].toString(),
      items: (json['items'] as List)
          .map(
            (item) => CartItem(
              product: Product.fromJson(item['product']),
              quantity: item['quantity'],
            ),
          )
          .toList(),
      subtotal: (json['subtotal'] ?? 0).toDouble(),
      deliveryFee: (json['delivery_fee'] ?? 0).toDouble(),
      total: (json['total'] ?? 0).toDouble(),
      address: Address.fromJson(json['address']),
      status: OrderStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => OrderStatus.pending,
      ),
      createdAt: DateTime.parse(json['created_at']),
      estimatedTime: json['estimated_time'],
      driverName: json['driver_name'],
      driverPhone: json['driver_phone'],
    );
  }

  @override
  List<Object?> get props => [
    id,
    userId,
    items,
    subtotal,
    deliveryFee,
    total,
    address,
    status,
    createdAt,
  ];
}
