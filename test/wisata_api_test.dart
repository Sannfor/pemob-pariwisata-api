import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:pariwisata_api/services/wisata_api.dart';

void main() {
  test(
    'fetchPage mengirim parameter pagination dan mem-parsing data',
    () async {
      late Uri requested;
      final client = MockClient((request) async {
        requested = request.url;
        return http.Response(
          jsonEncode([
            {
              'id': '1',
              'nama': 'Danau Toba',
              'lokasi': 'Sumatera Utara',
              'kategori': 'Danau',
              'rating': 4.8,
              'deskripsi': 'Danau vulkanik',
              'gambar': 'https://example.test/toba.jpg',
              'jamBuka': '08.00 - 18.00',
              'hargaTiket': 25000,
            },
          ]),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      });

      final api = WisataApi(
        baseUrl: 'https://example.test/api/v1/wisata',
        client: client,
      );
      final data = await api.fetchPage(page: 2, limit: 5);

      expect(requested.host, 'example.test');
      expect(requested.path, '/api/v1/wisata');
      expect(requested.queryParameters['page'], '2');
      expect(requested.queryParameters['limit'], '5');
      expect(data.single.nama, 'Danau Toba');
      expect(data.single.hargaTiket, 25000);
      client.close();
    },
  );

  test('fetchDetail memanggil resource berdasarkan id', () async {
    late Uri requested;
    final client = MockClient((request) async {
      requested = request.url;
      return http.Response(
        jsonEncode({
          'id': '7',
          'nama': 'Kawah Ijen',
          'lokasi': 'Jawa Timur',
          'kategori': 'Gunung',
          'rating': 4.6,
          'deskripsi': 'Kawah belerang',
          'gambar': 'https://example.test/ijen.jpg',
          'jamBuka': '01.00 - 12.00',
          'hargaTiket': 100000,
        }),
        200,
        headers: {'content-type': 'application/json; charset=utf-8'},
      );
    });

    final api = WisataApi(
      baseUrl: 'https://example.test/api/v1/wisata',
      client: client,
    );
    final data = await api.fetchDetail('7');

    expect(requested.toString(), 'https://example.test/api/v1/wisata/7');
    expect(data.nama, 'Kawah Ijen');
    client.close();
  });

  test('status non-200 dilempar sebagai error', () async {
    final client = MockClient((_) async => http.Response('gagal', 500));
    final api = WisataApi(
      baseUrl: 'https://example.test/api/v1/wisata',
      client: client,
    );

    await expectLater(api.fetchPage(page: 1), throwsException);
    client.close();
  });
}
