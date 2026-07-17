import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Kategori Sampah',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green[800],
        iconTheme: const IconThemeData(
          color: Colors.white,
        ), // Bikin tombol back bawaan jadi putih
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Pilih Jenis Sampah yang Ditemukan:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            // List Kategori Sampah
            _buildTrashCard(
              Icons.eco,
              'Sampah Organik',
              'Sisa makanan, daun gugur, kulit buah.',
              Colors.green,
            ),
            _buildTrashCard(
              Icons.layers,
              'Sampah Anorganik',
              'Plastik, botol kaca, kaleng bekas.',
              Colors.blue,
            ),
            _buildTrashCard(
              Icons.warning_amber_rounded,
              'Sampah B3 (Berbahaya)',
              'Baterai bekas, lampu, cairan kimia.',
              Colors.red,
            ),

            const Spacer(), // Mendorong tombol ke posisi paling bawah
            // Tombol Kembali dengan warna kontras abu-abu gelap/hitam biar beda
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors
                    .grey[900], // Warna gelap kontras terhadap background hijau muda
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.arrow_back_rounded),
              label: const Text(
                'Kembali ke Beranda',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                // Kembali ke Halaman Pertama menggunakan pop[cite: 1]
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi pembantu (Helper widget) untuk membuat item daftar sampah biar rapi
  Widget _buildTrashCard(
    IconData icon,
    String title,
    String desc,
    Color color,
  ) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(desc),
        trailing: Icon(Icons.chevron_right, color: Colors.grey[400]),
      ),
    );
  }
}
