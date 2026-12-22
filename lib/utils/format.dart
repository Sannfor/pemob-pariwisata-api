/// Format angka rupiah sederhana.
String formatRupiah(int nilai) {
  if (nilai <= 0) return 'Gratis';

  final String angka = nilai.toString();
  final StringBuffer hasil = StringBuffer();

  for (int i = 0; i < angka.length; i++) {
    if (i > 0 && (angka.length - i) % 3 == 0) {
      hasil.write('.');
    }
    hasil.write(angka[i]);
  }

  return 'Rp$hasil';
}

/// Gambar fallback lokal jika URL dari API kosong/tidak bisa dimuat.
String fallbackImage(String id) {
  final int nomor = int.tryParse(id) ?? 1;
  final int indeks = ((nomor - 1) % 6) + 1;
  return 'assets/images/wisata_$indeks.png';
}

bool validImageUrl(String url) {
  final Uri? uri = Uri.tryParse(url);
  return uri != null &&
      (uri.scheme == 'http' || uri.scheme == 'https') &&
      uri.host.isNotEmpty;
}
