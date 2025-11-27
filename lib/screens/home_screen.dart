import 'package:flutter/material.dart';
import '../models/amiibo_model.dart';
import '../services/api_service.dart';
import '../widgets/amiibo_card.dart';
import 'favorite_screen.dart'; // Kita akan buat ini setelahnya

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  int _currentIndex = 0; // Index 0 = Home, 1 = Favorite

  // List halaman untuk navigasi bottom bar
  // Kita gunakan placeholder widget dulu untuk favorite screen agar tidak error
  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      _buildHomeContent(), // Halaman 0: List dari API
      const FavoriteScreen(), // Halaman 1: List Favorite (Nanti kita buat)
    ];
  }

  // --- WIDGET HALAMAN UTAMA (API) ---
  Widget _buildHomeContent() {
    return FutureBuilder<List<AmiiboModel>>(
      future: _apiService
          .getAllAmiibos(), // Panggil fungsi API yang sudah kita buat
      builder: (context, snapshot) {
        // 1. Loading State
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        // 2. Error State
        else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        }
        // 3. Success State (Menampilkan List)
        else if (snapshot.hasData) {
          final amiibos = snapshot.data!;
          return ListView.builder(
            itemCount: amiibos.length,
            itemBuilder: (context, index) {
              return AmiiboCard(amiibo: amiibos[index]);
            },
          );
        }
        return const Center(child: Text("No Data Found"));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar dengan Title [cite: 13]
      appBar: AppBar(
        title: const Text('Nintendo Amiibo List'),
        centerTitle: true,
      ),
      // Body berubah sesuai tab yang dipilih
      body: _currentIndex == 0 ? _buildHomeContent() : const FavoriteScreen(),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
