import '../../domain/entities/car.dart';

class CarModel extends Car {
  const CarModel({
    required super.id,
    required super.brand,
    required super.model,
    required super.pricePerDay,
    required super.imageUrl,
    required super.fuelType,
    required super.transmission,
    required super.category, // Üst sınıfa gönderilecek yeni alan
  });

  factory CarModel.fromJson(Map<String, dynamic> json) {
    return CarModel(
      id: json['id'] ?? '',
      brand: json['brand'] ?? '',
      model: json['model'] ?? '',
      pricePerDay: (json['pricePerDay'] as num?)?.toDouble() ?? 0.0,
      imageUrl: json['imageUrl'] ?? '',
      fuelType: json['fuelType'] ?? '',
      transmission: json['transmission'] ?? '',
      category: json['category'] ?? 'Hepsi', // JSON'dan kategoriyi oku
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'brand': brand,
      'model': model,
      'pricePerDay': pricePerDay,
      'imageUrl': imageUrl,
      'fuelType': fuelType,
      'transmission': transmission,
      'category': category,
    };
  }
}
