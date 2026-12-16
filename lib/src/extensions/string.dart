part of '../../uni_color_model.dart';

String _normalizeHexBytes(String value) {
  final compact = value
      .replaceAll('#', '')
      .replaceAll(RegExp(r'\s+'), '')
      .toLowerCase();

  if (compact.isEmpty || !RegExp(r'^[0-9a-f]+$').hasMatch(compact)) {
    throw FormatException('Invalid hexadecimal color.', value);
  }

  if (compact.length == 1) {
    return compact * 6;
  }

  if (compact.length == 3) {
    return [for (final rune in compact.split('')) rune * 2].join();
  }

  if (compact.length.isEven && compact.length <= 10) {
    return compact;
  }

  throw FormatException('Invalid hexadecimal color length.', value);
}

String _normalizeInt8HexColor(String value) {
  final normalized = _normalizeHexBytes(value);
  if (normalized.length != 6 && normalized.length != 8) {
    throw FormatException('Expected a 6- or 8-digit int8 hex color.', value);
  }

  return normalized;
}

int _int8ChannelAt(String value, int channel) {
  final normalized = _normalizeHexBytes(value);
  final start = channel * 2;
  if (start + 2 > normalized.length) {
    throw FormatException('Missing int8 channel $channel.', value);
  }

  return int.parse('0x${normalized.substring(start, start + 2)}');
}

/// [String] doesn't know about the color representation:
/// the extension name interprets it
extension ColorModelStringExt on String {
  /// The zero channel of this color in an 8 bit value.
  int get int8Channel0Color => _int8ChannelAt(this, 0);

  /// The first channel of this color in an 8 bit value.
  int get int8Channel1Color => _int8ChannelAt(this, 1);

  /// The second channel of this color in an 8 bit value.
  int get int8Channel2Color => _int8ChannelAt(this, 2);

  /// The third channel of this color in an 8 bit value.
  int get int8Channel3Color => _int8ChannelAt(this, 3);

  /// The fourth channel of this color in an 8 bit value.
  int get int8Channel4Color => _int8ChannelAt(this, 4);

  /// `true` when a string can represent an ARGB int 8 color.
  bool get isArgbInt8HexColor {
    try {
      return _normalizeInt8HexColor(this).length == 8;
    } on FormatException {
      return false;
    }
  }

  /// `true` when a string can represent a RGB int 8 color.
  bool get isRgbInt8HexColor {
    try {
      return _normalizeInt8HexColor(this).length == 6;
    } on FormatException {
      return false;
    }
  }

  /// `true` when a string can represent an ARGB or RGB int 8 color.
  bool get isInt8HexColor => isArgbInt8HexColor || isRgbInt8HexColor;

  /// The string with latin characters only.
  String get normalizedNameColor =>
      replaceAll(RegExp(r'[\W_]+'), '').trim().toLowerCase();
}
