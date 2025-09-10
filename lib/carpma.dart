import 'package:flutter/material.dart';

class Carpma extends StatelessWidget {
  const Carpma({super.key});

  // Fonksiyon: a değerini 2^(b-1) ile çarpar
  int carp(int a, int b) {
    int multiplyByTwo(int x) {
      return x * 2;
    }

    int result = a;
    for (int i = 0; i < b - 1; i++) {
      result = multiplyByTwo(result);
    }
    return result;
  }

  @override
  Widget build(BuildContext context) {
    int a = 5;
    int b = 3;
    int sonuc = carp(a, b);

    return Scaffold(
      appBar: AppBar(title: const Text("Çarpma Sayfası")),
      backgroundColor: Colors.blueGrey,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "a = $a  b = $b",
              style: const TextStyle(
                fontSize: 25,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Sonuç: $sonuc",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
