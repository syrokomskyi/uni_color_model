part of '../../uni_color_model.dart';

String _normalizedArgbInt8Hex(String value) {
  final normalized = _normalizeInt8HexColor(value);
  return normalized.length == 6 ? '00$normalized' : normalized;
}

String _normalizedRgbInt8Hex(String value) {
  final normalized = _normalizeInt8HexColor(value);
  if (normalized.length != 6) {
    throw FormatException('Expected a 6-digit RGB int8 hex color.', value);
  }

  return normalized;
}

/// Converters for int 8 [String] hex.
extension ColorModelConverterInt8StringIntHexExt on String {
  /// ARGB -> ARGB
  int get argbInt8ToArgbInt8 => int.parse('0x${_normalizedArgbInt8Hex(this)}');

  ArgbInt8Color get argbInt8ToArgbInt8Color {
    final hex = _normalizedArgbInt8Hex(this);

    return ArgbInt8Color.argb(
      _int8ChannelAt(hex, 0),
      _int8ChannelAt(hex, 1),
      _int8ChannelAt(hex, 2),
      _int8ChannelAt(hex, 3),
    );
  }

  List<int> get argbInt8ToArgbInt8ListIntBits {
    final hex = _normalizedArgbInt8Hex(this);

    return [
      _int8ChannelAt(hex, 0),
      _int8ChannelAt(hex, 1),
      _int8ChannelAt(hex, 2),
      _int8ChannelAt(hex, 3),
    ];
  }

  String get argbInt8ToArgbInt8StringIntHex =>
      argbInt8ToArgbInt8Color.argbInt8StringIntHex;

  /// ARGB -> RGB
  int get argbInt8ToRgbInt8 => argbInt8ToArgbInt8 & 0x00ffffff;

  List<int> get argbInt8ToRgbInt8ListIntBits {
    final hex = _normalizedArgbInt8Hex(this);

    return [
      _int8ChannelAt(hex, 1),
      _int8ChannelAt(hex, 2),
      _int8ChannelAt(hex, 3),
    ];
  }

  String get argbInt8ToRgbInt8StringIntHex => argbInt8ToRgbInt8.hex(6);

  /// RGB -> ARGB
  /// ! Adds `0xff` to alpha if absent.
  int get rgbInt8ToArgbInt8 =>
      int.parse('0x${_normalizedRgbInt8Hex(this)}').rgbInt8ToArgbInt8;

  /// ! Adds `0xff` to alpha.
  ArgbInt8Color get rgbInt8ToArgbInt8Color {
    final hex = _normalizedRgbInt8Hex(this);

    return ArgbInt8Color.argb(
      0xff,
      _int8ChannelAt(hex, 0),
      _int8ChannelAt(hex, 1),
      _int8ChannelAt(hex, 2),
    );
  }

  /// ! Adds `0xff` to alpha.
  List<int> get rgbInt8ToArgbInt8ListIntBits {
    final hex = _normalizedRgbInt8Hex(this);

    return [
      0xff,
      _int8ChannelAt(hex, 0),
      _int8ChannelAt(hex, 1),
      _int8ChannelAt(hex, 2),
    ];
  }

  /// ! Adds `0xff` to alpha.
  String get rgbInt8ToArgbInt8StringIntHex => rgbInt8ToArgbInt8.hex(8);

  /// RGB -> RGB
  int get rgbInt8ToRgbInt8 => int.parse('0x${_normalizedRgbInt8Hex(this)}');

  RgbInt8Color get rgbInt8ToRgbInt8Color {
    final hex = _normalizedRgbInt8Hex(this);

    return RgbInt8Color.rgb(
      _int8ChannelAt(hex, 0),
      _int8ChannelAt(hex, 1),
      _int8ChannelAt(hex, 2),
    );
  }

  List<int> get rgbInt8ToRgbInt8ListIntBits {
    final hex = _normalizedRgbInt8Hex(this);

    return [
      _int8ChannelAt(hex, 0),
      _int8ChannelAt(hex, 1),
      _int8ChannelAt(hex, 2),
    ];
  }

  String get rgbInt8ToRgbInt8StringIntHex =>
      rgbInt8ToRgbInt8Color.rgbInt8StringIntHex;
}
