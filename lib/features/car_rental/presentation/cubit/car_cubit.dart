import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_cars.dart';
import '../../domain/entities/car.dart';
import 'car_state.dart';

class CarCubit extends Cubit<CarState> {
  final GetCars getCarsUseCase;

  List<Car> _allCars = []; // Orijinal tam liste
  final List<String> _favoriteCarIds = []; // Favori araç ID'leri
  String _currentCategory = "Hepsi"; // Seçili kategoriyi takip etmek için

  CarCubit({required this.getCarsUseCase}) : super(CarInitial());

  // --- GETTERS ---
  // UI'dan erişebilmek için private değişkene bir getter ekledik
  String get currentCategory => _currentCategory;

  // Favoriler sayfasında kullanılacak liste
  List<Car> get favoriteCars {
    return _allCars.where((car) => _favoriteCarIds.contains(car.id)).toList();
  }

  // --- METHODS ---

  // 1. Araçları Yükle
  Future<void> fetchCars() async {
    emit(CarLoading());
    try {
      final cars = await getCarsUseCase();
      _allCars = cars;
      emit(CarLoaded(List.from(_allCars)));
    } catch (e) {
      emit(CarError("Veriler yüklenemedi: $e"));
    }
  }

  // 2. Kategori Filtreleme
  void filterByCategory(String category) {
    _currentCategory = category;
    _applyFilters(); // Arama ve kategori filtrelerini birleştirerek uygula
  }

  // 3. Arama Fonksiyonu
  void searchCars(String query) {
    // Burada query boş olsa bile _applyFilters içinde yönetilecek
    _applyFilters(query: query);
  }

  // Ortak Filtreleme Mantığı (Hata payını azaltır)
  void _applyFilters({String query = ""}) {
    List<Car> filtered = _allCars;

    // Kategoriye göre filtrele
    if (_currentCategory != "Hepsi") {
      filtered = filtered
          .where(
            (car) =>
                car.category.toLowerCase() == _currentCategory.toLowerCase(),
          )
          .toList();
    }

    // Arama kelimesine göre filtrele
    if (query.isNotEmpty) {
      filtered = filtered.where((car) {
        final carName = "${car.brand} ${car.model}".toLowerCase();
        return carName.contains(query.toLowerCase());
      }).toList();
    }

    emit(CarLoaded(filtered));
  }

  // 4. Favori Ekle/Çıkar
  void toggleFavorite(String carId) {
    if (_favoriteCarIds.contains(carId)) {
      _favoriteCarIds.remove(carId);
    } else {
      _favoriteCarIds.add(carId);
    }

    // Mevcut state'i koruyarak arayüzü tetikle (Burası anında güncellenmesini sağlar)
    if (state is CarLoaded) {
      final currentList = (state as CarLoaded).cars;
      emit(CarLoaded(List.from(currentList)));
    }
  }

  // 5. Favori Kontrolü
  bool isFavorite(String carId) {
    return _favoriteCarIds.contains(carId);
  }
}
