// lib/main.dart

import 'package:flutter/material.dart';
import '/home_page.dart';

void main() {
  runApp(const StudentActivityTrackerApp());
}

class StudentActivityTrackerApp extends StatelessWidget {
  const StudentActivityTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Karena Anda menghapus Dark Mode dan Provider, kita tidak perlu MultiProvider di sini.
    // Jika Anda memiliki provider lain (seperti CartManager atau AuthManager),
    // Anda harus menggunakannya. Untuk saat ini, kita asumsikan hanya tampilan dasar.
    
    return MaterialApp(
      title: 'Student Activity Tracker',
      theme: ThemeData(
        // Menggunakan warna Indigo (sering digunakan untuk tema pendidikan/aplikasi)
        primarySwatch: Colors.indigo,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
          elevation: 1,
        ),
        // Mengatur tema menjadi Light Mode secara default
        brightness: Brightness.light, 
        useMaterial3: true,
      ),
      // Halaman awal aplikasi
      home: const HomePage(), 
    );
  }
} 