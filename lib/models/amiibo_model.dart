class AmiiboModel {
  // Kita mendefinisikan variabel sesuai data yang ada di API dan UI [cite: 15, 34-47]
  final String amiiboSeries;
  final String character;
  final String gameSeries;
  final String head;
  final String image;
  final String name;
  final String type;
  final String tail;
  // Release date kita buat nullable (?) karena kadang datanya kosong atau struktur objek
  final ReleaseDate? release;

  AmiiboModel({
    required this.amiiboSeries,
    required this.character,
    required this.gameSeries,
    required this.head,
    required this.image,
    required this.name,
    required this.type,
    required this.tail,
    this.release,
  });

  // --- FUNGSI 1: FACTORY FROM JSON ---
  // Fungsi ini bertugas mengambil data mentah (JSON) dari API
  // dan mengubahnya menjadi object AmiiboModel yang bisa kita pakai.
  factory AmiiboModel.fromJson(Map<String, dynamic> json) {
    return AmiiboModel(
      amiiboSeries:
          json['amiiboSeries'] ?? 'Unknown', // Proteksi jika data null
      character: json['character'] ?? 'Unknown',
      gameSeries: json['gameSeries'] ?? 'Unknown',
      head: json['head'] ?? '',
      image: json['image'] ?? '',
      name: json['name'] ?? 'Unknown',
      type: json['type'] ?? 'Unknown',
      tail: json['tail'] ?? '',
      // Khusus release date karena dia object di dalam object, perlu handling khusus
      release: json['release'] != null
          ? ReleaseDate.fromJson(json['release'])
          : null,
    );
  }

  // --- FUNGSI 2: TO JSON ---
  // Fungsi ini kebalikan dari di atas. Kita mengubah object Amiibo menjadi JSON.
  // PENTING: Ini WAJIB ada untuk fitur Favorite (Local Storage).
  // Shared Preferences hanya bisa menyimpan text (String/JSON), tidak bisa object.
  Map<String, dynamic> toJson() {
    return {
      'amiiboSeries': amiiboSeries,
      'character': character,
      'gameSeries': gameSeries,
      'head': head,
      'image': image,
      'name': name,
      'type': type,
      'tail': tail,
      'release': release?.toJson(),
    };
  }
}

// --- CLASS TAMBAHAN: RELEASE DATE ---
// Karena di dokumen Detail Screen menampilkan tanggal rilis per region (Australia, Europe, dll) [cite: 44-47]
class ReleaseDate {
  final String? au;
  final String? eu;
  final String? jp;
  final String? na;

  ReleaseDate({this.au, this.eu, this.jp, this.na});

  factory ReleaseDate.fromJson(Map<String, dynamic> json) {
    return ReleaseDate(
      au: json['au'],
      eu: json['eu'],
      jp: json['jp'],
      na: json['na'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'au': au, 'eu': eu, 'jp': jp, 'na': na};
  }
}
