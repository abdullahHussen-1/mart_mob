import 'package:equatable/equatable.dart';

class Category extends Equatable {
  final String id;
  final String name;
  final String image;
  final String? description;

  const Category({
    required this.id,
    required this.name,
    required this.image,
    this.description,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      image: json['image'] ?? '',
      description: json['description'],
    );
  }

  @override
  List<Object?> get props => [id, name, image, description];
}
