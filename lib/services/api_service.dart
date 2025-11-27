import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/amiibo_model.dart';

class ApiService {
  // Base URL sesuai dokumen soal [cite: 6]
  static const String _baseUrl = 'https://www.amiiboapi.com/api/amiibo';

  // Fungsi untuk mengambil semua data Amiibo (GET Request)
  // Mengembalikan List<AmiiboModel> agar siap ditampilkan
  Future<List<AmiiboModel>> getAllAmiibos() async {
    try {
      // 1. Melakukan request ke URL API [cite: 7]
      final response = await http.get(Uri.parse(_baseUrl));

      // 2. Cek apakah request berhasil (Status 200 = OK)
      if (response.statusCode == 200) {
        // 3. Decode response body (String) menjadi JSON (Map/List)
        final Map<String, dynamic> data = json.decode(response.body);

        // Perhatikan struktur API: Data list ada di dalam key bernama 'amiibo'
        final List<dynamic> amiiboList = data['amiibo'];

        // 4. Ubah setiap item JSON menjadi Object AmiiboModel menggunakan .map
        return amiiboList.map((json) => AmiiboModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal mengambil data dari API');
      }
    } catch (e) {
      // Tangkap error jika tidak ada internet atau url salah
      throw Exception('Error: $e');
    }
  }
}
