import 'package:flutter/material.dart';

import '../models/wisata.dart';
import '../utils/format.dart';

class WisataImage extends StatelessWidget {
  const WisataImage({
    super.key,
    required this.wisata,
    this.height = 170,
    this.fit = BoxFit.cover,
  });

  final Wisata wisata;
  final double height;
  final BoxFit fit;

  Widget _fallback() {
    final String lokal = fallbackImage(wisata.id, nama: wisata.nama);
    return Image.asset(
      lokal,
      key: ValueKey<String>('foto-lokal-$lokal'),
      height: height,
      width: double.infinity,
      fit: fit,
      gaplessPlayback: true,
      filterQuality: FilterQuality.medium,
      semanticLabel: 'Foto destinasi ${wisata.nama}',
      errorBuilder: (_, _, _) => Container(
        height: height,
        color: const Color(0xFFE2E8F0),
        child: const Icon(
          Icons.image_not_supported_outlined,
          color: Color(0xFF94A3B8),
          size: 40,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!validImageUrl(wisata.gambar)) {
      return _fallback();
    }

    return Image.network(
      wisata.gambar.trim(),
      key: ValueKey<String>('foto-jaringan-${wisata.id}'),
      height: height,
      width: double.infinity,
      fit: fit,
      gaplessPlayback: true,
      filterQuality: FilterQuality.medium,
      semanticLabel: 'Foto destinasi ${wisata.nama}',
      errorBuilder: (_, _, _) => _fallback(),
      loadingBuilder:
          (BuildContext context, Widget child, ImageChunkEvent? progress) {
            if (progress == null) return child;
            return Container(
              height: height,
              color: const Color(0xFFE2E8F0),
              child: const Center(
                child: Icon(
                  Icons.photo_outlined,
                  color: Color(0xFF94A3B8),
                  size: 32,
                ),
              ),
            );
          },
    );
  }
}
