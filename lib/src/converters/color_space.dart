part of '../../uni_color_model.dart';

double _clampUnit(double value) => value.clamp(0.0, 1.0).toDouble();

int _unitToInt8(double value) => (_clampUnit(value) * 255).round();

double _normalizeHue(double hue) {
  final normalized = hue % 360.0;
  return normalized < 0 ? normalized + 360.0 : normalized;
}

({double hue, double saturation, double lightness}) _rgbToHsl(
  double r,
  double g,
  double b,
) {
  final maxValue = max(r, max(g, b));
  final minValue = min(r, min(g, b));
  final delta = maxValue - minValue;
  final lightness = (maxValue + minValue) / 2;

  if (delta == 0) {
    return (hue: 0.0, saturation: 0.0, lightness: lightness);
  }

  final saturation = delta / (1 - (2 * lightness - 1).abs());
  final hue = _hueFromRgb(r, g, b, maxValue, delta);
  return (hue: hue, saturation: saturation, lightness: lightness);
}

({double hue, double saturation, double value}) _rgbToHsv(
  double r,
  double g,
  double b,
) {
  final maxValue = max(r, max(g, b));
  final minValue = min(r, min(g, b));
  final delta = maxValue - minValue;

  if (delta == 0) {
    return (hue: 0.0, saturation: 0.0, value: maxValue);
  }

  return (
    hue: _hueFromRgb(r, g, b, maxValue, delta),
    saturation: delta / maxValue,
    value: maxValue,
  );
}

double _hueFromRgb(
  double r,
  double g,
  double b,
  double maxValue,
  double delta,
) {
  double hue;
  if (maxValue == r) {
    hue = 60 * (((g - b) / delta) % 6);
  } else if (maxValue == g) {
    hue = 60 * ((b - r) / delta + 2);
  } else {
    hue = 60 * ((r - g) / delta + 4);
  }

  return _normalizeHue(hue);
}

({double r, double g, double b}) _hslToRgb(
  double hue,
  double saturation,
  double lightness,
) {
  final h = _normalizeHue(hue);
  final s = _clampUnit(saturation);
  final l = _clampUnit(lightness);
  final chroma = (1 - (2 * l - 1).abs()) * s;
  final x = chroma * (1 - ((h / 60) % 2 - 1).abs());
  final m = l - chroma / 2;
  final rgb = _hueSectorRgb(h, chroma, x);

  return (r: rgb.r + m, g: rgb.g + m, b: rgb.b + m);
}

({double r, double g, double b}) _hsvToRgb(
  double hue,
  double saturation,
  double value,
) {
  final h = _normalizeHue(hue);
  final s = _clampUnit(saturation);
  final v = _clampUnit(value);
  final chroma = v * s;
  final x = chroma * (1 - ((h / 60) % 2 - 1).abs());
  final m = v - chroma;
  final rgb = _hueSectorRgb(h, chroma, x);

  return (r: rgb.r + m, g: rgb.g + m, b: rgb.b + m);
}

({double r, double g, double b}) _hueSectorRgb(
  double hue,
  double chroma,
  double x,
) {
  if (hue < 60) {
    return (r: chroma, g: x, b: 0.0);
  }
  if (hue < 120) {
    return (r: x, g: chroma, b: 0.0);
  }
  if (hue < 180) {
    return (r: 0.0, g: chroma, b: x);
  }
  if (hue < 240) {
    return (r: 0.0, g: x, b: chroma);
  }
  if (hue < 300) {
    return (r: x, g: 0.0, b: chroma);
  }
  return (r: chroma, g: 0.0, b: x);
}

({int c, int m, int y, int k}) _rgbToCmyk(double r, double g, double b) {
  final maxValue = max(r, max(g, b));
  final black = 1 - maxValue;
  if (black >= 1) {
    return (c: 0, m: 0, y: 0, k: 255);
  }

  final denominator = 1 - black;
  return (
    c: _unitToInt8((1 - r - black) / denominator),
    m: _unitToInt8((1 - g - black) / denominator),
    y: _unitToInt8((1 - b - black) / denominator),
    k: _unitToInt8(black),
  );
}

({double r, double g, double b}) _cmykToRgb(int c, int m, int y, int k) {
  final cyan = _clampUnit(c / 255);
  final magenta = _clampUnit(m / 255);
  final yellow = _clampUnit(y / 255);
  final black = _clampUnit(k / 255);

  return (
    r: (1 - cyan) * (1 - black),
    g: (1 - magenta) * (1 - black),
    b: (1 - yellow) * (1 - black),
  );
}

double _linearizeSrgb(double channel) => channel <= 0.04045
    ? channel / 12.92
    : pow((channel + 0.055) / 1.055, 2.4).toDouble();

double _gammaEncodeSrgb(double channel) => channel <= 0.0031308
    ? 12.92 * channel
    : 1.055 * pow(channel, 1 / 2.4).toDouble() - 0.055;

({double x, double y, double z}) _rgbToXyz(double r, double g, double b) {
  final linearR = _linearizeSrgb(r);
  final linearG = _linearizeSrgb(g);
  final linearB = _linearizeSrgb(b);

  return (
    x: 0.4124564 * linearR + 0.3575761 * linearG + 0.1804375 * linearB,
    y: 0.2126729 * linearR + 0.7151522 * linearG + 0.0721750 * linearB,
    z: 0.0193339 * linearR + 0.1191920 * linearG + 0.9503041 * linearB,
  );
}

({double r, double g, double b}) _xyzToRgb(double x, double y, double z) {
  final linearR = 3.2404542 * x - 1.5371385 * y - 0.4985314 * z;
  final linearG = -0.9692660 * x + 1.8760108 * y + 0.0415560 * z;
  final linearB = 0.0556434 * x - 0.2040259 * y + 1.0572252 * z;

  return (
    r: _clampUnit(_gammaEncodeSrgb(linearR)),
    g: _clampUnit(_gammaEncodeSrgb(linearG)),
    b: _clampUnit(_gammaEncodeSrgb(linearB)),
  );
}

HslDoubleColor _hslWithMetadata(
  UniColor<num> source,
  double hue,
  double saturation,
  double lightness,
) => HslDoubleColor(
  channelPresentation: source.channelPresentation,
  channel1: hue,
  channel2: saturation,
  channel3: lightness,
  index: source.index,
  code: source.code,
  defaultLanguage: source.defaultLanguage,
  name: source.name,
  names: source.names,
  group: source.group,
);

HsvDoubleColor _hsvWithMetadata(
  UniColor<num> source,
  double hue,
  double saturation,
  double value,
) => HsvDoubleColor(
  channelPresentation: source.channelPresentation,
  channel1: hue,
  channel2: saturation,
  channel3: value,
  index: source.index,
  code: source.code,
  defaultLanguage: source.defaultLanguage,
  name: source.name,
  names: source.names,
  group: source.group,
);

CmykInt8Color _cmykWithMetadata(
  UniColor<num> source,
  int c,
  int m,
  int y,
  int k,
) => CmykInt8Color(
  channelPresentation: source.channelPresentation,
  channel1: c,
  channel2: m,
  channel3: y,
  channel4: k,
  index: source.index,
  code: source.code,
  defaultLanguage: source.defaultLanguage,
  name: source.name,
  names: source.names,
  group: source.group,
);

XyzDoubleColor _xyzWithMetadata(
  UniColor<num> source,
  double x,
  double y,
  double z,
) => XyzDoubleColor(
  channelPresentation: source.channelPresentation,
  channel1: x,
  channel2: y,
  channel3: z,
  index: source.index,
  code: source.code,
  defaultLanguage: source.defaultLanguage,
  name: source.name,
  names: source.names,
  group: source.group,
);

RgbDoubleColor _rgbDoubleWithMetadata(
  UniColor<num> source,
  double r,
  double g,
  double b,
) => RgbDoubleColor(
  channelPresentation: source.channelPresentation,
  channel1: r,
  channel2: g,
  channel3: b,
  index: source.index,
  code: source.code,
  defaultLanguage: source.defaultLanguage,
  name: source.name,
  names: source.names,
  group: source.group,
);

RgbInt8Color _rgbInt8WithMetadata(
  UniColor<num> source,
  double r,
  double g,
  double b,
) => RgbInt8Color(
  channelPresentation: source.channelPresentation,
  channel1: _unitToInt8(r),
  channel2: _unitToInt8(g),
  channel3: _unitToInt8(b),
  index: source.index,
  code: source.code,
  defaultLanguage: source.defaultLanguage,
  name: source.name,
  names: source.names,
  group: source.group,
);

ArgbInt8Color _argbInt8WithMetadata(
  UniColor<num> source,
  double a,
  double r,
  double g,
  double b,
) => ArgbInt8Color(
  channelPresentation: source.channelPresentation,
  channel0: _unitToInt8(a),
  channel1: _unitToInt8(r),
  channel2: _unitToInt8(g),
  channel3: _unitToInt8(b),
  index: source.index,
  code: source.code,
  defaultLanguage: source.defaultLanguage,
  name: source.name,
  names: source.names,
  group: source.group,
);

int _normalizedRgbInt8(double r, double g, double b) =>
    (_unitToInt8(r) << 16) | (_unitToInt8(g) << 8) | _unitToInt8(b);

int _normalizedArgbInt8(double a, double r, double g, double b) =>
    (_unitToInt8(a) << 24) |
    (_unitToInt8(r) << 16) |
    (_unitToInt8(g) << 8) |
    _unitToInt8(b);

/// Color-space conversions for normalized RGB double colors.
extension ColorSpaceConversionRgbDoubleExt on RgbDoubleColor {
  /// Converts this RGB color to HSL. Channels are interpreted as normalized
  /// `[0, 1]` RGB values and clipped to that range.
  HslDoubleColor get hslDoubleColor {
    final hsl = _rgbToHsl(
      _clampUnit(channel1),
      _clampUnit(channel2),
      _clampUnit(channel3),
    );
    return _hslWithMetadata(this, hsl.hue, hsl.saturation, hsl.lightness);
  }

  /// Converts this RGB color to HSV.
  HsvDoubleColor get hsvDoubleColor {
    final hsv = _rgbToHsv(
      _clampUnit(channel1),
      _clampUnit(channel2),
      _clampUnit(channel3),
    );
    return _hsvWithMetadata(this, hsv.hue, hsv.saturation, hsv.value);
  }

  /// Converts this RGB color to int8 CMYK.
  CmykInt8Color get cmykInt8Color {
    final cmyk = _rgbToCmyk(
      _clampUnit(channel1),
      _clampUnit(channel2),
      _clampUnit(channel3),
    );
    return _cmykWithMetadata(this, cmyk.c, cmyk.m, cmyk.y, cmyk.k);
  }

  /// Converts this RGB color to CIE XYZ using the sRGB/D65 matrix.
  XyzDoubleColor get xyzDoubleColor {
    final xyz = _rgbToXyz(
      _clampUnit(channel1),
      _clampUnit(channel2),
      _clampUnit(channel3),
    );
    return _xyzWithMetadata(this, xyz.x, xyz.y, xyz.z);
  }
}

/// Color-space conversions for RGB int8 colors.
extension ColorSpaceConversionRgbInt8Ext on RgbInt8Color {
  /// Converts this RGB color to HSL.
  HslDoubleColor get hslDoubleColor {
    final hsl = _rgbToHsl(channel1 / 255, channel2 / 255, channel3 / 255);
    return _hslWithMetadata(this, hsl.hue, hsl.saturation, hsl.lightness);
  }

  /// Converts this RGB color to HSV.
  HsvDoubleColor get hsvDoubleColor {
    final hsv = _rgbToHsv(channel1 / 255, channel2 / 255, channel3 / 255);
    return _hsvWithMetadata(this, hsv.hue, hsv.saturation, hsv.value);
  }

  /// Converts this RGB color to int8 CMYK.
  CmykInt8Color get cmykInt8Color {
    final cmyk = _rgbToCmyk(channel1 / 255, channel2 / 255, channel3 / 255);
    return _cmykWithMetadata(this, cmyk.c, cmyk.m, cmyk.y, cmyk.k);
  }

  /// Converts this RGB color to CIE XYZ using the sRGB/D65 matrix.
  XyzDoubleColor get xyzDoubleColor {
    final xyz = _rgbToXyz(channel1 / 255, channel2 / 255, channel3 / 255);
    return _xyzWithMetadata(this, xyz.x, xyz.y, xyz.z);
  }
}

/// Color-space conversions for ARGB int8 colors. Alpha is not part of the
/// HSL, HSV, CMYK, or XYZ models and is discarded.
extension ColorSpaceConversionArgbInt8Ext on ArgbInt8Color {
  /// Converts the RGB channels of this color to HSL, discarding alpha.
  HslDoubleColor get hslDoubleColor {
    final hsl = _rgbToHsl(channel1 / 255, channel2 / 255, channel3 / 255);
    return _hslWithMetadata(this, hsl.hue, hsl.saturation, hsl.lightness);
  }

  /// Converts the RGB channels of this color to HSV, discarding alpha.
  HsvDoubleColor get hsvDoubleColor {
    final hsv = _rgbToHsv(channel1 / 255, channel2 / 255, channel3 / 255);
    return _hsvWithMetadata(this, hsv.hue, hsv.saturation, hsv.value);
  }

  /// Converts the RGB channels of this color to int8 CMYK, discarding alpha.
  CmykInt8Color get cmykInt8Color {
    final cmyk = _rgbToCmyk(channel1 / 255, channel2 / 255, channel3 / 255);
    return _cmykWithMetadata(this, cmyk.c, cmyk.m, cmyk.y, cmyk.k);
  }

  /// Converts the RGB channels of this color to CIE XYZ, discarding alpha.
  XyzDoubleColor get xyzDoubleColor {
    final xyz = _rgbToXyz(channel1 / 255, channel2 / 255, channel3 / 255);
    return _xyzWithMetadata(this, xyz.x, xyz.y, xyz.z);
  }
}

/// Color-space conversions for ARGB double colors. Alpha is not part of the
/// HSL, HSV, CMYK, or XYZ models and is discarded.
extension ColorSpaceConversionArgbDoubleExt on ArgbDoubleColor {
  /// Converts the normalized RGB channels of this color to HSL,
  /// discarding alpha.
  HslDoubleColor get hslDoubleColor {
    final hsl = _rgbToHsl(
      _clampUnit(channel1),
      _clampUnit(channel2),
      _clampUnit(channel3),
    );
    return _hslWithMetadata(this, hsl.hue, hsl.saturation, hsl.lightness);
  }

  /// Converts the normalized RGB channels of this color to HSV,
  /// discarding alpha.
  HsvDoubleColor get hsvDoubleColor {
    final hsv = _rgbToHsv(
      _clampUnit(channel1),
      _clampUnit(channel2),
      _clampUnit(channel3),
    );
    return _hsvWithMetadata(this, hsv.hue, hsv.saturation, hsv.value);
  }

  /// Converts the normalized RGB channels of this color to int8 CMYK,
  /// discarding alpha.
  CmykInt8Color get cmykInt8Color {
    final cmyk = _rgbToCmyk(
      _clampUnit(channel1),
      _clampUnit(channel2),
      _clampUnit(channel3),
    );
    return _cmykWithMetadata(this, cmyk.c, cmyk.m, cmyk.y, cmyk.k);
  }

  /// Converts the normalized RGB channels of this color to CIE XYZ,
  /// discarding alpha.
  XyzDoubleColor get xyzDoubleColor {
    final xyz = _rgbToXyz(
      _clampUnit(channel1),
      _clampUnit(channel2),
      _clampUnit(channel3),
    );
    return _xyzWithMetadata(this, xyz.x, xyz.y, xyz.z);
  }
}

/// Color-space conversions for HSL colors.
extension ColorSpaceConversionHslDoubleExt on HslDoubleColor {
  /// Converts this HSL color to normalized RGB.
  RgbDoubleColor get rgbDoubleColor {
    final rgb = _hslToRgb(hue, saturation, lightness);
    return _rgbDoubleWithMetadata(this, rgb.r, rgb.g, rgb.b);
  }

  /// Converts this HSL color to int8 RGB.
  RgbInt8Color get rgbInt8Color {
    final rgb = _hslToRgb(hue, saturation, lightness);
    return _rgbInt8WithMetadata(this, rgb.r, rgb.g, rgb.b);
  }

  /// Converts this HSL color through RGB to HSV.
  HsvDoubleColor get hsvDoubleColor => rgbDoubleColor.hsvDoubleColor;

  /// Converts this HSL color through RGB to int8 CMYK.
  CmykInt8Color get cmykInt8Color => rgbDoubleColor.cmykInt8Color;

  /// Converts this HSL color through RGB to CIE XYZ.
  XyzDoubleColor get xyzDoubleColor => rgbDoubleColor.xyzDoubleColor;
}

/// Color-space conversions for HSV colors.
extension ColorSpaceConversionHsvDoubleExt on HsvDoubleColor {
  /// Converts this HSV color to normalized RGB.
  RgbDoubleColor get rgbDoubleColor {
    final rgb = _hsvToRgb(hue, saturation, value);
    return _rgbDoubleWithMetadata(this, rgb.r, rgb.g, rgb.b);
  }

  /// Converts this HSV color to int8 RGB.
  RgbInt8Color get rgbInt8Color {
    final rgb = _hsvToRgb(hue, saturation, value);
    return _rgbInt8WithMetadata(this, rgb.r, rgb.g, rgb.b);
  }

  /// Converts this HSV color through RGB to HSL.
  HslDoubleColor get hslDoubleColor => rgbDoubleColor.hslDoubleColor;

  /// Converts this HSV color through RGB to int8 CMYK.
  CmykInt8Color get cmykInt8Color => rgbDoubleColor.cmykInt8Color;

  /// Converts this HSV color through RGB to CIE XYZ.
  XyzDoubleColor get xyzDoubleColor => rgbDoubleColor.xyzDoubleColor;
}

/// Color-space conversions for int8 CMYK colors.
extension ColorSpaceConversionCmykInt8Ext on CmykInt8Color {
  /// Converts this CMYK color to normalized RGB.
  RgbDoubleColor get rgbDoubleColor {
    final rgb = _cmykToRgb(c, m, y, k);
    return _rgbDoubleWithMetadata(this, rgb.r, rgb.g, rgb.b);
  }

  /// Converts this CMYK color to int8 RGB.
  RgbInt8Color get rgbInt8Color {
    final rgb = _cmykToRgb(c, m, y, k);
    return _rgbInt8WithMetadata(this, rgb.r, rgb.g, rgb.b);
  }

  /// Converts this CMYK color through RGB to HSL.
  HslDoubleColor get hslDoubleColor => rgbDoubleColor.hslDoubleColor;

  /// Converts this CMYK color through RGB to HSV.
  HsvDoubleColor get hsvDoubleColor => rgbDoubleColor.hsvDoubleColor;

  /// Converts this CMYK color through RGB to CIE XYZ.
  XyzDoubleColor get xyzDoubleColor => rgbDoubleColor.xyzDoubleColor;
}

/// Color-space conversions for CIE XYZ colors.
extension ColorSpaceConversionXyzDoubleExt on XyzDoubleColor {
  /// Converts this XYZ color to normalized RGB. Out-of-gamut channels are
  /// clipped to `[0, 1]`.
  RgbDoubleColor get rgbDoubleColor {
    final rgb = _xyzToRgb(x, y, z);
    return _rgbDoubleWithMetadata(this, rgb.r, rgb.g, rgb.b);
  }

  /// Converts this XYZ color to int8 RGB. Out-of-gamut channels are clipped.
  RgbInt8Color get rgbInt8Color {
    final rgb = _xyzToRgb(x, y, z);
    return _rgbInt8WithMetadata(this, rgb.r, rgb.g, rgb.b);
  }

  /// Converts this XYZ color through RGB to HSL.
  HslDoubleColor get hslDoubleColor => rgbDoubleColor.hslDoubleColor;

  /// Converts this XYZ color through RGB to HSV.
  HsvDoubleColor get hsvDoubleColor => rgbDoubleColor.hsvDoubleColor;

  /// Converts this XYZ color through RGB to int8 CMYK.
  CmykInt8Color get cmykInt8Color => rgbDoubleColor.cmykInt8Color;
}

/// Normalized-double representation conversions for RGB colors.
extension NormalizedRgbDoubleRepresentationExt on RgbDoubleColor {
  /// Converts normalized RGB channels to a packed int8 RGB integer.
  int get rgbInt8 => _normalizedRgbInt8(channel1, channel2, channel3);

  /// Converts normalized RGB channels to a packed opaque int8 ARGB integer.
  int get argbInt8 => _normalizedArgbInt8(1, channel1, channel2, channel3);

  /// Converts normalized RGB channels to int8 RGB.
  RgbInt8Color get rgbInt8Color =>
      _rgbInt8WithMetadata(this, channel1, channel2, channel3);

  /// Converts normalized RGB channels to opaque int8 ARGB.
  ArgbInt8Color get argbInt8Color =>
      _argbInt8WithMetadata(this, 1, channel1, channel2, channel3);

  /// Converts normalized RGB channels to int8 RGB channel bits.
  List<int> get rgbInt8ListIntBits => [
    _unitToInt8(channel1),
    _unitToInt8(channel2),
    _unitToInt8(channel3),
  ];

  /// Converts normalized RGB channels to opaque int8 ARGB channel bits.
  List<int> get argbInt8ListIntBits => [
    0xff,
    _unitToInt8(channel1),
    _unitToInt8(channel2),
    _unitToInt8(channel3),
  ];

  /// Converts normalized RGB channels to a six-digit RGB hex string.
  String get rgbInt8StringIntHex => rgbInt8.hex(6);

  /// Converts normalized RGB channels to an eight-digit opaque ARGB hex string.
  String get argbInt8StringIntHex => argbInt8.hex(8);
}

/// Normalized-double representation conversions for ARGB colors.
extension NormalizedArgbDoubleRepresentationExt on ArgbDoubleColor {
  /// Converts normalized ARGB channels to a packed int8 ARGB integer.
  int get argbInt8 =>
      _normalizedArgbInt8(channel0 ?? 1, channel1, channel2, channel3);

  /// Converts normalized ARGB channels to a packed int8 RGB integer,
  /// discarding alpha.
  int get rgbInt8 => _normalizedRgbInt8(channel1, channel2, channel3);

  /// Converts normalized ARGB channels to int8 ARGB.
  ArgbInt8Color get argbInt8Color =>
      _argbInt8WithMetadata(this, channel0 ?? 1, channel1, channel2, channel3);

  /// Converts normalized ARGB channels to int8 RGB, discarding alpha.
  RgbInt8Color get rgbInt8Color =>
      _rgbInt8WithMetadata(this, channel1, channel2, channel3);

  /// Converts normalized ARGB channels to int8 ARGB channel bits.
  List<int> get argbInt8ListIntBits => [
    _unitToInt8(channel0 ?? 1),
    _unitToInt8(channel1),
    _unitToInt8(channel2),
    _unitToInt8(channel3),
  ];

  /// Converts normalized ARGB channels to int8 RGB channel bits,
  /// discarding alpha.
  List<int> get rgbInt8ListIntBits => [
    _unitToInt8(channel1),
    _unitToInt8(channel2),
    _unitToInt8(channel3),
  ];

  /// Converts normalized ARGB channels to an eight-digit ARGB hex string.
  String get argbInt8StringIntHex => argbInt8.hex(8);

  /// Converts normalized ARGB channels to a six-digit RGB hex string,
  /// discarding alpha.
  String get rgbInt8StringIntHex => rgbInt8.hex(6);
}
