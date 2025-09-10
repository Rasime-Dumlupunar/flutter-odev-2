import 'package:flutter/material.dart';
import 'carpma.dart';
import 'liste.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Dikdörtgen alanı fonksiyonu
  double alanHesapla(double uzunKenar, double kisaKenar) {
    return uzunKenar * kisaKenar;
  }

  @override
  Widget build(BuildContext context) {
    double uzunKenar = 9.54;
    double kisaKenar = 4.76;

    double alan = alanHesapla(uzunKenar, kisaKenar);

    return MaterialApp(
      home: Builder(
        builder: (context) => Scaffold(
          backgroundColor: Colors.tealAccent,
          appBar: AppBar(title: const Text('Dikdörtgen Alan Hesaplama')),
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Uzun Kenar: $uzunKenar\n'
                  'Kısa Kenar: $kisaKenar\n'
                  'Alan: $alan',
                  style: const TextStyle(fontSize: 20),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amberAccent,
                    foregroundColor: Colors.black,
                    textStyle: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  child: const Text('Çarpma sayfasına git'),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const Carpma()),
                    );
                  },
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amberAccent,
                    foregroundColor: Colors.black,
                    textStyle: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  child: const Text('Liste sayfasına git'),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const Liste()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
