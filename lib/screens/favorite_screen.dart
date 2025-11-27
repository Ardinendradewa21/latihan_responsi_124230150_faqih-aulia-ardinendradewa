import 'package:flutter/material.dart';
import '../models/amiibo_model.dart';
import '../services/db_service.dart';
import '../widgets/amiibo_card.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({Key? key}) : super(key: key);

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final DbService _dbService = DbService();
  List<AmiiboModel> _favorites = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites(); // Load data saat halaman dibuka
  }

  // Fungsi reload data (dipanggil saat init atau setelah hapus)
  void _loadFavorites() async {
    final data = await _dbService.getFavorites();
    setState(() {
      _favorites = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar Favorite [cite: 49]
      appBar: AppBar(title: const Text("Favorites")),
      body: _favorites.isEmpty
          ? const Center(child: Text("No favorites yet"))
          : ListView.builder(
              itemCount: _favorites.length,
              itemBuilder: (context, index) {
                final item = _favorites[index];

                // DISMISSIBLE: Widget untuk fitur Swipe to Delete [cite: 50]
                return Dismissible(
                  // Key wajib unik agar Flutter tahu item mana yang digeser
                  key: Key(item.head + item.tail),

                  // Background merah saat digeser (Visual cue)
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),

                  // Arah swipe: Horizontal (Kiri/Kanan)
                  direction: DismissDirection.horizontal,

                  // Logika saat swipe selesai
                  onDismissed: (direction) async {
                    // 1. Hapus dari database
                    await _dbService.removeFavorite(item);

                    // 2. Update UI (hapus dari list memory)
                    setState(() {
                      _favorites.removeAt(index);
                    });

                    // 3. Tampilkan Snackbar [cite: 59]
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${item.name} removed from favorites'),
                      ),
                    );
                  },

                  // Child-nya adalah kartu item itu sendiri
                  child: AmiiboCard(amiibo: item),
                );
              },
            ),
    );
  }
}
