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

/// Foto lokal berlisensi untuk setiap destinasi. Dipakai ketika URL gambar
/// dari API kosong, tidak valid, gagal dimuat, atau perangkat sedang offline.
const Map<String, String> fotoLokalDestinasi = <String, String>{
  'danau toba': 'assets/images/danau_toba_foto.jpg',
  'raja ampat': 'assets/images/raja_ampat_foto.jpg',
  'candi borobudur': 'assets/images/borobudur_foto.jpg',
  'gunung bromo': 'assets/images/bromo_foto.jpg',
  'ubud': 'assets/images/ubud_foto.jpg',
  'tanjung puting': 'assets/images/tanjung_puting_foto.jpg',
  'kawah ijen': 'assets/images/kawah_ijen_foto.jpg',
  'pantai kuta': 'assets/images/pantai_kuta_foto.jpg',
  'danau kelimutu': 'assets/images/danau_kelimutu_foto.jpg',
  'candi prambanan': 'assets/images/candi_prambanan_foto.jpg',
  'bukit lawang': 'assets/images/bukit_lawang_foto.jpg',
  'pantai derawan': 'assets/images/pantai_derawan_foto.jpg',
};

String fallbackImage(String id, {String? nama}) {
  final String kunciNama = (nama ?? '').trim().toLowerCase();
  final String? dariNama = fotoLokalDestinasi[kunciNama];
  if (dariNama != null) return dariNama;
  final int nomor = int.tryParse(id) ?? 1;
  final List<String> semua = fotoLokalDestinasi.values.toList(growable: false);
  return semua[(nomor - 1) % semua.length];
}

bool validImageUrl(String url) {
  final Uri? uri = Uri.tryParse(url.trim());
  return uri != null &&
      (uri.scheme == 'http' || uri.scheme == 'https') &&
      uri.host.isNotEmpty;
}
