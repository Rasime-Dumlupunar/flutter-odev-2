import 'package:flutter/material.dart';

class Liste extends StatelessWidget {
  const Liste({super.key});

  // Liste silme
  void listedenSil(List list, dynamic veri) {
    list.remove(veri);
  }

  @override
  Widget build(BuildContext context) {
    List<String> meyveler = ['Muz', 'Kiraz', 'Avokado', 'Armut'];
    listedenSil(meyveler, 'Armut');

    // Sekiller objeleri
    final sekil1 = Sekil(isim: 'Dikdörtgen', alan: 20.0);
    final sekil2 = Sekil(isim: 'Kare', alan: 16.0);
    final sekil3 = Sekil(isim: 'Daire', alan: 12.56);
    final sekil4 = Sekil(isim: 'Üçgen', alan: 10.0);
    final sekil5 = Sekil(isim: 'Paralelkenar', alan: 18.0);
    final sekillerListesi = [sekil1, sekil2, sekil3, sekil4, sekil5];

    return Scaffold(
      appBar: AppBar(title: const Text("Liste ve Şekiller")),
      backgroundColor: Colors.greenAccent,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Meyveler Listesi (Armut Silindi):',
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              ...meyveler.map(
                (m) => Text('- $m', style: const TextStyle(fontSize: 16)),
              ),

              const SizedBox(height: 20),
              const Text('Şekiller Listesi:', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 8),
              ...sekillerListesi.map(
                (s) => Text(
                  '${s.isim}, Alan: ${s.alan}',
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Sekil class
class Sekil {
  String isim;
  double alan;
  Sekil({required this.isim, required this.alan});
}
