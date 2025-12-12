import 'package:equatable/equatable.dart';

class Address extends Equatable {
  final String id;
  final String title;
  final String fullAddress;
  final String city;
  final String? details;
  final double? latitude;
  final double? longitude;
  final bool isDefault;

  const Address({
    required this.id,
    required this.title,
    required this.fullAddress,
    required this.city,
    this.details,
    this.latitude,
    this.longitude,
    this.isDefault = false,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'].toString(),
      title: json['title'] ?? '',
      fullAddress: json['full_address'] ?? '',
      city: json['city'] ?? '',
      details: json['details'],
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
      isDefault: json['is_default'] ?? false,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    fullAddress,
    city,
    details,
    latitude,
    longitude,
    isDefault,
  ];
}
