import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  // HAPUS: Parameter isDark dan onThemeChange
  
  const ProfilePage({super.key}); // Sederhanakan constructor

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profil Mahasiswa")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              // Ganti dengan jalur aset gambar yang benar
              backgroundImage: AssetImage('assets/image/farhan.jpg'), 
            ),
            const SizedBox(height: 20),

            // Identitas
            const Text(
              "Muhammad Farhan Chablullah",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Text("NIM: 701230078"),
            const Text("Kelas: 5B Sistem Informasi"), // Perbaikan case

            const SizedBox(height: 30),

            // HAPUS: Widget Row dan Switch untuk Dark Mode
            
            // Contoh tombol navigasi atau informasi tambahan
            TextButton.icon(
              onPressed: () {
                // Aksi: Misalnya navigasi ke Settings atau halaman lain
              },
              icon: const Icon(Icons.settings),
              label: const Text("Pengaturan Akun"),
            )
          ],
        ),
      ),
    );
  }
}
