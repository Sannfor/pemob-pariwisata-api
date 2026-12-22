import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/wisata.dart';

class WisataApi {
  WisataApi({String? baseUrl, http.Client? client})
    : baseUrl = baseUrl ?? _configuredBaseUrl,
      _client = client ?? http.Client();

  /// Alamat API diisi lewat `--dart-define=WISATA_API_BASE_URL=...` sehingga
  /// tidak ada endpoint yang di-hardcode di repositori publik.
  static const String _configuredBaseUrl = String.fromEnvironment(
    'WISATA_API_BASE_URL',
    defaultValue: 'https://example.invalid/api/v1/wisata',
  );

  final String baseUrl;
  final http.Client _client;
  // Emulator yang sangat sibuk dapat memerlukan lebih dari 15 detik untuk
  // menyelesaikan permintaan pertama; batas ini tetap menghasilkan error UI
  // yang jelas bila server benar-benar tidak dapat dijangkau.
  static const Duration _batasWaktu = Duration(seconds: 45);

  Future<List<Wisata>> fetchPage({required int page, int limit = 5}) async {
    final Uri uri = Uri.parse('$baseUrl?page=$page&limit=$limit');
    final http.Response response = await _client.get(uri).timeout(_batasWaktu);

    if (response.statusCode != 200) {
      throw Exception('Gagal memuat data (${response.statusCode})');
    }

    final dynamic decoded = jsonDecode(response.body);

    // MockAPI bisa mengembalikan array langsung atau objek {value: [...]}.
    final List<dynamic> rawList;
    if (decoded is List) {
      rawList = decoded;
    } else if (decoded is Map<String, dynamic> && decoded['value'] is List) {
      rawList = decoded['value'] as List<dynamic>;
    } else {
      throw Exception('Format respons API tidak dikenali');
    }

    return rawList
        .whereType<Map<String, dynamic>>()
        .map(Wisata.fromJson)
        .toList();
  }

  Future<Wisata> fetchDetail(String id) async {
    final Uri uri = Uri.parse('$baseUrl/$id');
    final http.Response response = await _client.get(uri).timeout(_batasWaktu);

    if (response.statusCode != 200) {
      throw Exception('Gagal memuat detail (${response.statusCode})');
    }

    final dynamic decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw Exception('Format detail API tidak dikenali');
    }
    return Wisata.fromJson(decoded);
  }
}
