// ignore_for_file: avoid_print

import 'package:uni_color_model/uni_color_model.dart';

void main() {
  final color = 0x1805db.rgbInt8ToRgbInt8Color;
  print(color.int24Hex);
  print(color.hasAlpha);
  print('Red channel: #${color.r.hex()}');

  final hsl = color.hslDoubleColor;
  final cmyk = color.cmykInt8Color;
  final roundTrip = hsl.rgbInt8Color;

  print('HSL hue: ${hsl.hue.round()}');
  print('CMYK: ${cmyk.int32Hex}');
  print('HSL round trip: ${roundTrip.rgbInt8StringIntHex}');
}
