import 'package:flutter_test/flutter_test.dart';
import 'package:pariwisata_api/models/wisata.dart';
import 'package:pariwisata_api/utils/format.dart';

void main() {
  test('parsing data API', () {
    final Wisata w = Wisata.fromJson(<String, dynamic>{
      'id': '7',
      'nama': 'Kawah Ijen',
      'lokasi': 'Jawa Timur',
      'kategori': 'Gunung',
      'rating': 4.6,
      'deskripsi': 'Danau asam',
      'gambar': 'https://example.com/foto.jpg',
      'jamBuka': '01.00 - 12.00',
      'hargaTiket': 100000,
    });

    expect(w.nama, 'Kawah Ijen');
    expect(w.rating, 4.6);
    expect(w.hargaTiket, 100000);
    expect(w.jamBuka, '01.00 - 12.00');
  });

  test('format rupiah dan fallback gambar', () {
    expect(formatRupiah(12000), 'Rp12.000');
    expect(formatRupiah(0), 'Gratis');
    expect(fallbackImage('7'), 'assets/images/wisata_1.png');
  });
}
