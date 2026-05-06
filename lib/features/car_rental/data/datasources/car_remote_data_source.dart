import '../models/car_model.dart';

abstract class CarRemoteDataSource {
  Future<List<CarModel>> getCarsFromApi();
}

class CarRemoteDataSourceImpl implements CarRemoteDataSource {
  @override
  Future<List<CarModel>> getCarsFromApi() async {
    await Future.delayed(
      const Duration(seconds: 2),
    ); // İnternet hızı simülasyonu

    return [
      const CarModel(
        id: '1',
        brand: 'Mercedes',
        model: 'G-Wagon',
        pricePerDay: 450,
        imageUrl: 'assets/mercedes.jpg',
        fuelType: 'Benzin',
        transmission: 'Otomatik',
        category: 'SUV', // Kategori eklendi
      ),
      const CarModel(
        id: '2',
        brand: 'Porsche',
        model: '911 Carrera',
        pricePerDay: 600,
        imageUrl: 'assets/porsche.jpg',
        fuelType: 'Benzin',
        transmission: 'Otomatik',
        category: 'Spor', // Kategori eklendi
      ),
      const CarModel(
        id: '3',
        brand: 'Tesla',
        model: 'Model S',
        pricePerDay: 500,
        imageUrl: 'assets/tesla.jpg',
        fuelType: 'Elektrik',
        transmission: 'Otomatik',
        category: 'Elektrikli', // Kategori eklendi
      ),
      const CarModel(
        id: '4',
        brand: 'Rolls Royce',
        model: 'Phantom',
        pricePerDay: 1200,
        imageUrl: 'assets/rollsroyce.jpg',
        fuelType: 'Benzin',
        transmission: 'Otomatik',
        category: 'Lüks', // Kategori eklendi
      ),
    ];
  }
}
