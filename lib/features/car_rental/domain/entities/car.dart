import 'package:equatable/equatable.dart';

class Car extends Equatable {
  final String id;
  final String brand;
  final String model;
  final double pricePerDay;
  final String imageUrl;
  final String fuelType;
  final String transmission;
  final String category; // Sedan, SUV, Spor, vb.

  const Car({
    required this.id,
    required this.brand,
    required this.model,
    required this.pricePerDay,
    required this.imageUrl,
    required this.fuelType,
    required this.transmission,
    required this.category,
  });

  @override
  List<Object?> get props => [
    id,
    brand,
    model,
    pricePerDay,
    imageUrl,
    fuelType,
    transmission,
  ];
}
