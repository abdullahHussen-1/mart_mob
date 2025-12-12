import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final String image;
  final String categoryId;
  final double rating;
  final int stock;
  final String? unit;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.image,
    required this.categoryId,
    this.rating = 0.0,
    this.stock = 0,
    this.unit,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      image: json['image'] ?? '',
      categoryId: json['category_id'].toString(),
      rating: (json['rating'] ?? 0.0).toDouble(),
      stock: json['stock'] ?? 0,
      unit: json['unit'],
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    price,
    image,
    categoryId,
    rating,
    stock,
    unit,
  ];
}
