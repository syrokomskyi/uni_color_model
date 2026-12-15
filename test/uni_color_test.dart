import 'package:uni_color_model/uni_color_model.dart';
import 'package:test/test.dart';

void main() {
  group('UniColor', () {
    final a = RgbInt8Color.rgb(0x15, 0x44, 0x06);
    final b = RgbInt8Color.rgb(0x15, 0x44, 0x06);
    final c = RgbInt8Color.rgb(0xC5, 0xC4, 0xC6);

    test('operator ==, same values', () {
      expect(a == a, isTrue, reason: '$a != $c');
      expect(a == b, isTrue, reason: '$a != $c');
    });

    test('operator ==, different values', () {
      expect(a == c, isFalse, reason: '$a == $c');
    });

    test('missing alpha does not equal explicit transparent alpha', () {
      final rgb = RgbInt8Color.rgb(0x0a, 0x1b, 0x2c);
      final transparent = ArgbInt8Color.argb(0x00, 0x0a, 0x1b, 0x2c);

      expect(rgb.hasAlpha, isFalse);
      expect(transparent.hasAlpha, isTrue);
      expect(rgb == transparent, isFalse);
    });

    test('deep metadata equality uses values rather than list identity', () {
      UniColor<int> color() => UniColor(
            channelDepths: [8, 8, 8, 8, 8],
            channelRanges: [
              (0, 255),
              (0, 255),
              (0, 255),
              (0, 255),
              (0, 255),
            ],
            model: ColorModel.rgb,
            channel1: 0x0a,
            channel2: 0x1b,
            channel3: 0x2c,
            channel4: 0,
          );

      final deepA = color();
      final deepB = color();

      expect(deepA == deepB, isTrue);
    });

    test('hashCode is stable and consistent with equality', () {
      UniColor<int> color() => UniColor(
            channelDepths: [8, 8, 8, 8, 8],
            channelRanges: [
              (0, 255),
              (0, 255),
              (0, 255),
              (0, 255),
              (0, 255),
            ],
            model: ColorModel.rgb,
            channel1: 0x0a,
            channel2: 0x1b,
            channel3: 0x2c,
            channel4: 0,
          );

      final deepA = color();
      final deepB = color();
      final firstHash = deepA.hashCode;

      expect(deepA.hashCode, firstHash);
      expect(deepB.hashCode, firstHash);
    });

    test('unnamed colors do not report a synthetic empty name', () {
      final unnamed = RgbInt8Color.rgb(0x0a, 0x1b, 0x2c);

      expect(unnamed.name, isEmpty);
      expect(unnamed.names.map, isEmpty);
      expect(unnamed.hasName, isFalse);
    });

    test('Names uses deep value equality', () {
      final first = Names(Map.of(const {'en': 'red', 'de': 'rot'}));
      final second = Names(Map.of(const {'en': 'red', 'de': 'rot'}));

      expect(first, second);
      expect(first.hashCode, second.hashCode);
    });

    test('explicit default-language name wins inside the effective names map',
        () {
      final color = RgbInt8Color(
        channel1: 0x0a,
        channel2: 0x1b,
        channel3: 0x2c,
        name: 'red',
        names: const Names({'en': 'rouge', 'de': 'rot'}),
      );

      expect(color.name, 'red');
      expect(color.names['en'], 'red');
      expect(color.names['de'], 'rot');
      expect(color.hasName, isTrue);
    });
  });
}
