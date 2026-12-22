import 'package:flutter/material.dart';

import 'package:pariwisata_api/models/wisata.dart';
import 'package:pariwisata_api/pages/detail_page.dart';

/// Entry point khusus screenshot halaman detail.
void main() {
  const Wisata wisata = Wisata(
    id: '1',
    nama: 'Danau Toba',
    lokasi: 'Sumatera Utara',
    kategori: 'Danau',
    rating: 4.8,
    deskripsi:
        'Danau vulkanik terbesar di dunia dengan pemandangan kaldera yang '
        'megah dan budaya Batak di sekitar Pulau Samosir.',
    gambar:
        'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c4/'
        'Lake_Toba_and_the_surrounding_hills.jpg/960px-'
        'Lake_Toba_and_the_surrounding_hills.jpg',
    jamBuka: '08.00 - 18.00',
    hargaTiket: 25000,
  );

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F766E),
          secondary: const Color(0xFFF59E0B),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F9F8),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF0F172A),
          elevation: 0,
          surfaceTintColor: Colors.white,
        ),
      ),
      home: const DetailPage(wisata: wisata),
    ),
  );
}
