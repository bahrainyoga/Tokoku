import 'package:flutter/material.dart';
// Mengimpor package Material dari Flutter.
// Package ini menyediakan berbagai widget dan fitur dasar untuk membuat
// tampilan aplikasi, seperti MaterialApp, Scaffold, Text, Button, dan lain-lain.

import 'login_screen.dart';
// Mengimpor file login_screen.dart.
// File ini berisi class LoginScreen yang akan digunakan sebagai
// halaman pertama aplikasi.

// ==========================================================
// FUNGSI UTAMA / ENTRY POINT APLIKASI
// ==========================================================

void main() {
  // Fungsi main() merupakan titik awal atau entry point dari program Dart.
  // Ketika aplikasi Flutter dijalankan, program akan mulai mengeksekusi
  // kode dari fungsi main() ini.
  //
  // runApp() digunakan untuk menjalankan aplikasi Flutter.
  // Di sini TokokuApp() diberikan sebagai widget utama atau root widget
  // dari aplikasi.
  //
  // const digunakan karena TokokuApp tidak memiliki data yang berubah
  // ketika pertama kali dibuat, sehingga widget bisa dibuat secara konstan.

  runApp(const TokokuApp());
}

// ==========================================================
// WIDGET UTAMA APLIKASI
// ==========================================================

class TokokuApp extends StatelessWidget {
  // TokokuApp adalah widget utama yang menjadi root dari aplikasi.
  //
  // StatelessWidget digunakan karena konfigurasi utama aplikasi ini
  // tidak memiliki state yang berubah-ubah secara langsung.
  // Pengaturan seperti tema, judul aplikasi, dan halaman awal
  // ditentukan di dalam widget ini.

  const TokokuApp({super.key});
  // Constructor TokokuApp.
  // super.key digunakan untuk meneruskan key ke StatelessWidget.
  // const membuat object TokokuApp dapat dibuat sebagai constant widget
  // selama seluruh data yang digunakan juga bersifat konstan.

  @override
  Widget build(BuildContext context) {
    // Method build() bertugas membangun atau menghasilkan tampilan widget.
    //
    // Flutter akan memanggil method ini ketika membutuhkan tampilan
    // dari TokokuApp.
    //
    // BuildContext memberikan informasi mengenai posisi widget ini
    // di dalam struktur atau widget tree aplikasi.

    return MaterialApp(
      // MaterialApp menjadi konfigurasi utama aplikasi Flutter.
      //
      // Di dalam MaterialApp kita bisa menentukan berbagai pengaturan
      // seperti judul aplikasi, tema, halaman awal, dan konfigurasi
      // navigasi dasar aplikasi.

      debugShowCheckedModeBanner: false,
      // Secara default Flutter menampilkan tulisan "DEBUG" di pojok
      // kanan atas ketika aplikasi dijalankan dalam mode debug.
      //
      // Dengan memberikan nilai false, banner tersebut disembunyikan
      // supaya tampilan aplikasi terlihat lebih bersih saat dijalankan.

      title: 'Tokoku',
      // Menentukan nama atau title dari aplikasi.
      // Pada project ini nama aplikasi yang digunakan adalah "Tokoku".

      theme: ThemeData(
        // ThemeData digunakan untuk mengatur tema atau gaya utama aplikasi.
        //
        // Dengan menggunakan ThemeData, kita bisa menentukan warna,
        // font, bentuk komponen, dan berbagai gaya visual aplikasi
        // secara terpusat.

        colorScheme: ColorScheme.fromSeed(
          // Membuat skema warna aplikasi berdasarkan satu warna utama.
          // Flutter akan menghasilkan beberapa variasi warna yang
          // digunakan oleh komponen Material di dalam aplikasi.

          seedColor: Colors.blue,
          // Warna dasar atau warna utama yang digunakan untuk membuat
          // ColorScheme aplikasi adalah warna biru.
        ),

        useMaterial3: true,
        // Mengaktifkan Material 3 pada aplikasi.
        //
        // Material 3 merupakan sistem desain terbaru dari Flutter
        // yang memberikan tampilan dan komponen UI yang lebih modern.
      ),

      home: const LoginScreen(),
      // Properti home menentukan halaman pertama yang ditampilkan
      // ketika aplikasi mulai dijalankan.
      //
      // Pada project Tokoku, halaman pertama yang ditampilkan adalah
      // LoginScreen.
      //
      // Jadi alurnya adalah:
      //
      // main()
      //   ↓
      // runApp()
      //   ↓
      // TokokuApp
      //   ↓
      // MaterialApp
      //   ↓
      // LoginScreen
      //
      // Setelah pengguna berhasil login, barulah aplikasi akan
      // melakukan navigasi dari LoginScreen menuju HomeScreen.
    );
  }
}