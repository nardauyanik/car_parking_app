import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// Yollarını klasör yapına göre korudum:
import 'features/car_rental/data/datasources/car_remote_data_source.dart';
import 'features/car_rental/data/repositories/car_repository_impl.dart';
import 'features/car_rental/domain/usecases/get_cars.dart';
import 'features/car_rental/presentation/cubit/car_cubit.dart';
// Splash Screen importunu eklemeyi unutma:
import 'features/car_rental/presentation/pages/splash_screen.dart';

void main() {
  // 1. Veri Kaynakları ve Repository Kurulumu
  final dataSource = CarRemoteDataSourceImpl();
  final repository = CarRepositoryImpl(remoteDataSource: dataSource);
  final getCarsUseCase = GetCars(repository);

  runApp(
    // CarCubit'i en üstte sağlıyoruz ki uygulama açılır açılmaz fetchCars başlasın
    BlocProvider(
      create: (context) =>
          CarCubit(getCarsUseCase: getCarsUseCase)..fetchCars(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lüks Araç Kiralama',
      themeMode: ThemeMode.system,
      // home parametresini SplashScreen olarak güncelledik
      home: const SplashScreen(),
      // Temanı istersen buradan daha da detaylandırabilirsin
      theme: ThemeData(useMaterial3: true, primarySwatch: Colors.blue),
    );
  }
}
