import 'package:flutter/material.dart';
import '../models/amiibo_model.dart';
import '../services/db_service.dart';

class DetailScreen extends StatefulWidget {
  final AmiiboModel amiibo;

  const DetailScreen({Key? key, required this.amiibo}) : super(key: key);

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final DbService _dbService = DbService();
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkStatus();
  }

  void _checkStatus() async {
    bool status = await _dbService.isFavorite(widget.amiibo);
    setState(() {
      isFavorite = status;
    });
  }

  void _toggleFavorite() async {
    await _dbService.toggleFavorite(widget.amiibo);
    _checkStatus();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFavorite ? 'Removed from favorites' : 'Added to favorites',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Amiibo Details'),
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.white,
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Besar di Tengah
            Center(
              child: Hero(
                // Efek animasi transisi gambar
                tag: widget.amiibo.image,
                child: Image.network(widget.amiibo.image, height: 250),
              ),
            ),
            const SizedBox(height: 20),

            // Nama Karakter Besar
            Center(
              child: Text(
                widget.amiibo.name,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Divider(),

            // Informasi Detail (Dibuat method biar rapi)
            _buildInfoRow('Amiibo Series', widget.amiibo.amiiboSeries),
            _buildInfoRow('Game Series', widget.amiibo.gameSeries),
            _buildInfoRow('Character', widget.amiibo.character),
            _buildInfoRow('Type', widget.amiibo.type),
            _buildInfoRow('Head', widget.amiibo.head),
            _buildInfoRow('Tail', widget.amiibo.tail),

            const SizedBox(height: 20),
            const Text(
              "Release Dates",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const Divider(),

            // Menampilkan tanggal rilis per region
            _buildInfoRow('Australia', widget.amiibo.release?.au ?? '-'),
            _buildInfoRow('Europe', widget.amiibo.release?.eu ?? '-'),
            _buildInfoRow('Japan', widget.amiibo.release?.jp ?? '-'),
            _buildInfoRow('North America', widget.amiibo.release?.na ?? '-'),
          ],
        ),
      ),
    );
  }

  // Widget kecil untuk membuat baris info rapi
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
