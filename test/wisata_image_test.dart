import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pariwisata_api/models/wisata.dart';
import 'package:pariwisata_api/widgets/wisata_image.dart';

void main() {
  testWidgets('Raja Ampat tanpa URL API langsung memakai foto lokal', (
    WidgetTester tester,
  ) async {
    const Wisata rajaAmpat = Wisata(
      id: '2',
      nama: 'Raja Ampat',
      lokasi: 'Papua Barat',
      kategori: 'Pantai',
      rating: 4.9,
      deskripsi: 'Kepulauan Raja Ampat.',
      gambar: '',
      jamBuka: '08.00 - 18.00',
      hargaTiket: 500000,
    );
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: WisataImage(wisata: rajaAmpat, height: 160)),
      ),
    );
    await tester.pumpAndSettle();
    expect(
      find.byKey(
        const ValueKey<String>('foto-lokal-assets/images/raja_ampat_foto.jpg'),
      ),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.image_not_supported_outlined), findsNothing);
  });
}
