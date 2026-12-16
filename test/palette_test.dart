import 'package:uni_color_model/uni_color_model.dart';
import 'package:test/test.dart';

void main() {
  group('Palette - load from file', () {
    test('absent file', () {
      expect(
        () => UniPalette<int>.file(
          'test/data/palettes/absent_file.json',
          ColorModel.rgb,
        ),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('empty', () {
      expect(
        () => UniPalette<int>.file(
          'test/data/palettes/empty.json',
          ColorModel.rgb,
        ),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('1 color', () {
      expect(
        () => UniPalette<int>.file(
          'test/data/palettes/1_color.json',
          ColorModel.rgb,
        ),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('2 colors', () {
      final palette = UniPalette<num>.file(
        'test/data/palettes/black_white.json',
        ColorModel.rgb,
      );
      expect(palette.count, 2);
      expect(palette.list.first.rgbInt8StringIntHex, '000000');
      expect(palette.list.last.rgbInt8StringIntHex, 'ffffff');
    });

    test('grey_0_255', () {
      final palette = UniPalette<int>.file(
        'test/data/palettes/grey_0_255.json',
        ColorModel.rgb,
      );
      expect(palette.count, 256);
    });

    test('RGB rows default to opaque alpha', () {
      final palette = UniPalette<int>.file(
        'test/data/palettes/black_white.json',
        ColorModel.rgb,
      );

      expect(palette.list.first.channel0, 0xff);
      expect(palette.list.last.channel0, 0xff);
    });

    test('ARGB rows preserve explicit alpha', () {
      final palette = UniPalette<int>.file(
        'test/data/palettes/alpha_rgb.json',
        ColorModel.rgb,
      );

      expect(palette.list.first.channel0, 0xff);
      expect(palette.list.first.rgbInt8StringIntHex, '0a141e');
      expect(palette.list.last.channel0, 0x80);
      expect(palette.list.last.rgbInt8StringIntHex, '28323c');
    });

    test('rows with invalid channel counts are rejected deliberately', () {
      expect(
        () => UniPalette<int>.file(
          'test/data/palettes/invalid_row_length.json',
          ColorModel.rgb,
        ),
        throwsA(isA<FormatException>()),
      );
    });

    test('rows with out-of-range channel values are rejected deliberately', () {
      expect(
        () => UniPalette<int>.file(
          'test/data/palettes/invalid_channel_value.json',
          ColorModel.rgb,
        ),
        throwsA(isA<FormatException>()),
      );
    });

    test('rows with non-integer channel values are rejected deliberately', () {
      expect(
        () => UniPalette<int>.file(
          'test/data/palettes/invalid_channel_type.json',
          ColorModel.rgb,
        ),
        throwsA(isA<FormatException>()),
      );
    });
  });
}
