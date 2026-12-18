import 'package:test/test.dart';
import 'package:uni_color_model/uni_color_model.dart';

void main() {
  group('RGB to color spaces', () {
    test('converts red to HSL, HSV, CMYK, and XYZ', () {
      const red = RgbInt8Color(channel1: 255, channel2: 0, channel3: 0);

      final hsl = red.hslDoubleColor;
      expect(hsl.hue, closeTo(0, 1e-9));
      expect(hsl.saturation, closeTo(1, 1e-9));
      expect(hsl.lightness, closeTo(0.5, 1e-9));

      final hsv = red.hsvDoubleColor;
      expect(hsv.hue, closeTo(0, 1e-9));
      expect(hsv.saturation, closeTo(1, 1e-9));
      expect(hsv.value, closeTo(1, 1e-9));

      final cmyk = red.cmykInt8Color;
      expect((cmyk.c, cmyk.m, cmyk.y, cmyk.k), (0, 255, 255, 0));

      final xyz = red.xyzDoubleColor;
      expect(xyz.x, closeTo(0.4124, 0.0001));
      expect(xyz.y, closeTo(0.2126, 0.0001));
      expect(xyz.z, closeTo(0.0193, 0.0001));
    });

    test('converts white and black to CMYK', () {
      const white = RgbInt8Color(channel1: 255, channel2: 255, channel3: 255);
      const black = RgbInt8Color(channel1: 0, channel2: 0, channel3: 0);

      final whiteCmyk = white.cmykInt8Color;
      final blackCmyk = black.cmykInt8Color;

      expect(
        (whiteCmyk.c, whiteCmyk.m, whiteCmyk.y, whiteCmyk.k),
        (0, 0, 0, 0),
      );
      expect(
        (blackCmyk.c, blackCmyk.m, blackCmyk.y, blackCmyk.k),
        (0, 0, 0, 255),
      );
    });
  });

  group('color spaces to RGB', () {
    test('converts HSL blue to RGB', () {
      const hsl = HslDoubleColor(channel1: 240, channel2: 1, channel3: 0.5);

      final rgb = hsl.rgbInt8Color;
      expect((rgb.r, rgb.g, rgb.b), (0, 0, 255));
    });

    test('converts HSV green to RGB', () {
      const hsv = HsvDoubleColor(channel1: 120, channel2: 1, channel3: 1);

      final rgb = hsv.rgbInt8Color;
      expect((rgb.r, rgb.g, rgb.b), (0, 255, 0));
    });

    test('converts CMYK red to RGB', () {
      const cmyk = CmykInt8Color(
        channel1: 0,
        channel2: 255,
        channel3: 255,
        channel4: 0,
      );

      final rgb = cmyk.rgbInt8Color;
      expect((rgb.r, rgb.g, rgb.b), (255, 0, 0));
    });

    test('converts XYZ red to RGB', () {
      const xyz = XyzDoubleColor(
        channel1: 0.4124,
        channel2: 0.2126,
        channel3: 0.0193,
      );

      final rgb = xyz.rgbInt8Color;
      expect((rgb.r, rgb.g, rgb.b), (255, 0, 0));
    });
  });

  test('semantic factories, hue normalization, and CMYK serialization', () {
    final blue = HslDoubleColor.hsl(-120, 1, 0.5).rgbInt8Color;
    final green = HsvDoubleColor.hsv(480, 1, 1).rgbInt8Color;
    final cmyk = CmykInt8Color.cmyk(0, 255, 255, 0);
    final white = XyzDoubleColor.xyz(0.95047, 1, 1.08883).rgbInt8Color;

    expect((blue.r, blue.g, blue.b), (0, 0, 255));
    expect((green.r, green.g, green.b), (0, 255, 0));
    expect(cmyk.int32Hex, '00ffff00');
    expect((white.r, white.g, white.b), (255, 255, 255));
  });

  group('normalized double RGB representation', () {
    test('converts normalized double RGB channels to int8 RGB', () {
      const color = RgbDoubleColor(channel1: 1, channel2: 0.5, channel3: 0);

      final rgb = color.rgbInt8Color;

      expect((rgb.r, rgb.g, rgb.b), (255, 128, 0));
      expect(color.rgbInt8, 0xff8000);
    });

    test('converts normalized double ARGB channels to int8 ARGB', () {
      const color = ArgbDoubleColor(
        channel0: 0.5,
        channel1: 1,
        channel2: 0.5,
        channel3: 0,
      );

      final argb = color.argbInt8Color;

      expect((argb.channel0, argb.r, argb.g, argb.b), (128, 255, 128, 0));
      expect(argb.toString(), '80ff8000');
    });
  });

  group('round trips', () {
    test('round-trips achromatic colors through HSL', () {
      for (final channel in [0, 1, 64, 128, 254, 255]) {
        final source = RgbInt8Color.rgb(channel, channel, channel);

        final hsl = source.hslDoubleColor;
        final roundTrip = hsl.rgbInt8Color;

        expect(hsl.hue, closeTo(0, 1e-9), reason: 'hue for channel $channel');
        expect(
          hsl.saturation,
          closeTo(0, 1e-9),
          reason: 'saturation for channel $channel',
        );
        expect(
          hsl.lightness,
          closeTo(channel / 255, 1e-9),
          reason: 'lightness for channel $channel',
        );
        expect(
          (roundTrip.r, roundTrip.g, roundTrip.b),
          (channel, channel, channel),
          reason: 'HSL round trip for achromatic channel $channel',
        );
      }
    });

    test('round-trips primary colors through HSL and HSV', () {
      for (final channels in [
        (255, 0, 0),
        (0, 255, 0),
        (0, 0, 255),
        (24, 5, 219),
      ]) {
        final source = RgbInt8Color.rgb(channels.$1, channels.$2, channels.$3);

        final hslRoundTrip = source.hslDoubleColor.rgbInt8Color;
        final hsvRoundTrip = source.hsvDoubleColor.rgbInt8Color;

        expect(
          (hslRoundTrip.r, hslRoundTrip.g, hslRoundTrip.b),
          channels,
          reason: 'HSL round trip for $channels',
        );
        expect(
          (hsvRoundTrip.r, hsvRoundTrip.g, hsvRoundTrip.b),
          channels,
          reason: 'HSV round trip for $channels',
        );
      }
    });

    test('round-trips colors through CMYK and XYZ', () {
      for (final channels in [
        (255, 0, 0),
        (0, 255, 0),
        (0, 0, 255),
        (255, 255, 255),
        (0, 0, 0),
        (24, 5, 219),
      ]) {
        final source = RgbInt8Color.rgb(channels.$1, channels.$2, channels.$3);

        final cmykRoundTrip = source.cmykInt8Color.rgbInt8Color;
        final xyzRoundTrip = source.xyzDoubleColor.rgbInt8Color;

        expect(
          (cmykRoundTrip.r, cmykRoundTrip.g, cmykRoundTrip.b),
          channels,
          reason: 'CMYK round trip for $channels',
        );
        expect(
          (xyzRoundTrip.r, xyzRoundTrip.g, xyzRoundTrip.b),
          channels,
          reason: 'XYZ round trip for $channels',
        );
      }
    });
  });

  test('preserves color metadata in conversions', () {
    const source = RgbInt8Color(
      channel1: 255,
      channel2: 0,
      channel3: 0,
      index: 7,
      code: 'red',
      name: 'Red',
      group: 'primary',
    );

    final hsl = source.hslDoubleColor;
    final roundTrip = hsl.rgbInt8Color;

    expect(hsl.index, 7);
    expect(hsl.code, 'red');
    expect(hsl.name, 'Red');
    expect(hsl.group, 'primary');
    expect(roundTrip.index, 7);
    expect(roundTrip.code, 'red');
    expect(roundTrip.name, 'Red');
    expect(roundTrip.group, 'primary');
  });
}
