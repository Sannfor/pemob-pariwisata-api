import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pariwisata_api/utils/format.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'kedua belas foto lokal destinasi tersedia dan dapat didekode',
    () async {
      expect(fotoLokalDestinasi, hasLength(12));
      expect(fotoLokalDestinasi.values.toSet(), hasLength(12));
      for (final MapEntry<String, String> item in fotoLokalDestinasi.entries) {
        final ByteData data = await rootBundle.load(item.value);
        expect(data.lengthInBytes, greaterThan(50000), reason: item.key);
        final ui.ImmutableBuffer buffer =
            await ui.ImmutableBuffer.fromUint8List(
              data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
            );
        final ui.ImageDescriptor descriptor = await ui.ImageDescriptor.encoded(
          buffer,
        );
        expect(descriptor.width, 1200, reason: item.key);
        expect(descriptor.height, 750, reason: item.key);
        final ui.Codec codec = await descriptor.instantiateCodec();
        final ui.FrameInfo frame = await codec.getNextFrame();
        expect(frame.image.width, 1200);
        frame.image.dispose();
        codec.dispose();
        descriptor.dispose();
        buffer.dispose();
      }
    },
  );
}
