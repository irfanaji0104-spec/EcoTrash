import 'package:flutter/material.dart';
import 'home_page.dart'; // Mengimpor file kedua untuk navigasi

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoTrash Scanner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Pewarnaan utama bertema hijau lingkungan
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(
          0xfff4f9f4,
        ), // Background hijau sangat muda
      ),
      home: const FirstScreen(), // Mengarah ke halaman utama
    );
  }
}

class FirstScreen extends StatelessWidget {
  const FirstScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'EcoTrash App',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green[800], // Hijau tua kontras
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Ikon besar bertema lingkungan
              Icon(
                Icons.recycling_rounded,
                size: 100,
                color: Colors.green[700],
              ),
              const SizedBox(height: 24),
              Text(
                'Mulai Pilah Sampahmu!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[900],
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Satu langkah kecil darimu dengan memilah sampah, dapat menyelamatkan bumi kita dari kerusakan masa depan.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
              const SizedBox(height: 40),
              // Tombol Navigasi dengan warna kontras tinggi (Amber/Kuning)
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      Colors.amber[700], // Kontras tinggi terhadap warna hijau
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 5,
                ),
                icon: const Icon(Icons.arrow_forward_rounded),
                label: const Text(
                  'Mulai Pilah Sampah',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  // Navigasi pindah ke Halaman Kedua (home_page.dart)
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const HomePage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
