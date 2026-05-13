// lib/main.dart
// Langkah 6: Menyatukan Semua Komponen
// [OK] Inisialisasi aplikasi
// [OK] Mengatur tema global
// [OK] Menjadikan Login Screen sebagai rute awal

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Workshop Login App',
      debugShowCheckedModeBanner: false,

      // Tema global menggunakan Google Fonts
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF533483),
          brightness: Brightness.dark,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(
          ThemeData.dark().textTheme,
        ),
        useMaterial3: true,
      ),

      // Rute awal: Login Screen
      home: const LoginScreen(),
    );
  }
}
