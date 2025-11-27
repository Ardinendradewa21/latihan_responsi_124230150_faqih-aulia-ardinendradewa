import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/amiibo_model.dart';

class DbService {
  // Key unik untuk menyimpan data di memori HP
  static const String _key = 'favorite_amiibos';

  // --- FUNGSI 1: AMBIL DATA FAVORITE ---
  // Dipakai untuk menampilkan list di Favorite Screen [cite: 50]
  Future<List<AmiiboModel>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    // Ambil list string dari storage. Jika kosong, kembalikan list kosong [].
    final List<String> savedList = prefs.getStringList(_key) ?? [];

    // Ubah kembali String JSON -> Object AmiiboModel
    return savedList
        .map((item) => AmiiboModel.fromJson(json.decode(item)))
        .toList();
  }

  // --- FUNGSI 2: TOGGLE FAVORITE (TAMBAH/HAPUS) ---
  // Dipakai saat menekan icon hati di Home/Detail [cite: 16, 30]
  Future<void> toggleFavorite(AmiiboModel amiibo) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> savedList = prefs.getStringList(_key) ?? [];

    // Kita ubah object jadi String JSON agar bisa dibandingkan dan disimpan
    String itemJson = json.encode(amiibo.toJson());

    if (savedList.contains(itemJson)) {
      // Jika data sudah ada, berarti user ingin UN-FAVORITE (Hapus)
      savedList.remove(itemJson);
    } else {
      // Jika data belum ada, berarti user ingin FAVORITE (Simpan)
      savedList.add(itemJson);
    }

    // Simpan list terbaru ke storage
    await prefs.setStringList(_key, savedList);
  }

  // --- FUNGSI 3: CEK STATUS FAVORITE ---
  // Untuk menentukan warna icon hati (Merah/Abu-abu)
  Future<bool> isFavorite(AmiiboModel amiibo) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> savedList = prefs.getStringList(_key) ?? [];

    String itemJson = json.encode(amiibo.toJson());
    return savedList.contains(itemJson);
  }

  // --- FUNGSI 4: HAPUS SPESIFIK ---
  // Dipakai untuk fitur Swipe to Delete di Favorite Screen [cite: 50]
  Future<void> removeFavorite(AmiiboModel amiibo) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> savedList = prefs.getStringList(_key) ?? [];

    String itemJson = json.encode(amiibo.toJson());
    savedList.remove(itemJson); // Hapus item

    await prefs.setStringList(_key, savedList); // Simpan perubahan
  }
}
