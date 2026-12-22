class Wisata {
  const Wisata({
    required this.id,
    required this.nama,
    required this.lokasi,
    required this.kategori,
    required this.rating,
    required this.deskripsi,
    required this.gambar,
    required this.jamBuka,
    required this.hargaTiket,
  });

  final String id;
  final String nama;
  final String lokasi;
  final String kategori;
  final double rating;
  final String deskripsi;
  final String gambar;
  final String jamBuka;
  final int hargaTiket;

  factory Wisata.fromJson(Map<String, dynamic> json) {
    return Wisata(
      id: json['id']?.toString() ?? '',
      nama: json['nama']?.toString() ?? 'Tanpa Nama',
      lokasi: json['lokasi']?.toString() ?? '-',
      kategori: json['kategori']?.toString() ?? 'Umum',
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      deskripsi: json['deskripsi']?.toString() ?? '-',
      gambar: json['gambar']?.toString() ?? '',
      jamBuka: json['jamBuka']?.toString() ?? '-',
      hargaTiket: (json['hargaTiket'] as num?)?.toInt() ?? 0,
    );
  }
}
