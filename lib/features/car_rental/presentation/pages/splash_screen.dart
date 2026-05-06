import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'car_list_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Animasyonun keyfini sürmek için süreyi 4 saniye yaptık
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 1000),
            pageBuilder: (context, animation, secondaryAnimation) =>
                const CarListPage(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Lüks hissini artırmak için tamamen siyah arka plan
      backgroundColor: const Color(0xFF000000),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // İNDİRDİĞİN YEREL DOSYA BURADA KULLANILIYOR
            Lottie.asset(
              'assets/Car.json', // Dosya adının tam olarak bu olduğundan emin ol
              width: 350,
              height: 350,
              fit: BoxFit.contain,
              // Dosya bulunamazsa veya okunamazsa mavi araba ikonu gösterir
              errorBuilder: (context, error, stackTrace) {
                print(
                  "Lottie Hatası: $error",
                ); // Hata olursa debug console'da gör
                return const Icon(
                  Icons.directions_car_filled,
                  size: 100,
                  color: Colors.blue,
                );
              },
            ),
            const SizedBox(height: 10),
            const Text(
              "LUXE RENTAL",
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w900,
                letterSpacing: 6.0,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              "Yolculuk Başlıyor...",
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 16,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
