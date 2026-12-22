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
    expect(fallbackImage('7'), 'assets/images/kawah_ijen_foto.jpg');
    expect(
      fallbackImage('2', nama: 'Raja Ampat'),
      'assets/images/raja_ampat_foto.jpg',
    );
    expect(
      fallbackImage('99', nama: 'Pantai Kuta'),
      'assets/images/pantai_kuta_foto.jpg',
    );
    expect(validImageUrl(''), isFalse);
    expect(validImageUrl('   '), isFalse);
    expect(validImageUrl('  https://example.com/foto.jpg  '), isTrue);
  });
}
