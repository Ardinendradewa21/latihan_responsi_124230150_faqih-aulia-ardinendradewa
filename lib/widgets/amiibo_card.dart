import 'package:flutter/material.dart';
import '../models/amiibo_model.dart';
import '../screens/detail_screen.dart'; // Kita akan buat ini nanti
import '../services/db_service.dart';

class AmiiboCard extends StatefulWidget {
  final AmiiboModel amiibo;

  const AmiiboCard({Key? key, required this.amiibo}) : super(key: key);

  @override
  State<AmiiboCard> createState() => _AmiiboCardState();
}

class _AmiiboCardState extends State<AmiiboCard> {
  final DbService _dbService = DbService();
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavoriteStatus();
  }

  // Cek apakah item ini ada di database local?
  void _checkFavoriteStatus() async {
    bool status = await _dbService.isFavorite(widget.amiibo);
    if (mounted) {
      setState(() {
        isFavorite = status;
      });
    }
  }

  // Fungsi saat tombol love ditekan
  void _toggleFavorite() async {
    await _dbService.toggleFavorite(widget.amiibo);
    _checkFavoriteStatus(); // Cek ulang untuk update warna icon

    // Tampilkan feedback visual (Snackbar) opsional
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFavorite ? 'Removed from favorites' : 'Added to favorites',
        ),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        // 1. Menampilkan Gambar dari API
        leading: Image.network(
          widget.amiibo.image,
          width: 60,
          errorBuilder: (ctx, error, stack) =>
              Icon(Icons.error), // Error handling gambar
        ),
        // 2. Menampilkan Nama & Game Series
        title: Text(
          widget.amiibo.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(widget.amiibo.gameSeries),
        // 3. Icon Favorite (Simpan ke Local Storage) [cite: 16]
        trailing: IconButton(
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Colors.red : Colors.grey,
          ),
          onPressed: _toggleFavorite,
        ),
        // 4. Klik Item mengarah ke DetailScreen [cite: 18]
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(amiibo: widget.amiibo),
            ),
          ).then((_) => _checkFavoriteStatus());
          // .then di atas berguna saat kita kembali dari detail screen,
          // status favorite akan dicek ulang (siapa tahu diubah di detail screen).
        },
      ),
    );
  }
}
