import 'package:flutter/material.dart';
// Pastikan baris import ini tidak merah.
// Jika merah, hapus dan ketik ulang manual agar suggestion muncul.
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  }); // Menggunakan super.key (gaya baru) atau {Key? key} : super(key: key) juga boleh

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nintendo Amiibo App',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
      ),
      // Ini memanggil HomeScreen yang ada di folder screens/
      home: const HomeScreen(),
    );
  }
}
