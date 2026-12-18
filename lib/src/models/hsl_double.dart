part of '../../uni_color_model.dart';

/// HSL double model of color.
///
/// Hue is expressed in degrees in the range `[0, 360)`. Saturation and
/// lightness are normalized to `[0, 1]`.
class HslDoubleColor extends DoubleColor {
  const HslDoubleColor({
    super.channelPresentation,
    required super.channel1,
    required super.channel2,
    required super.channel3,
    super.index,
    super.code,
    super.defaultLanguage,
    super.name,
    super.names,
    super.group,
  }) : super(
         model: ColorModel.hsl,
         channel4: 0.0,
         channelRanges: const [
           (0.0, 0.0),
           (0.0, 360.0),
           (0.0, 1.0),
           (0.0, 1.0),
           (0.0, 0.0),
         ],
       );

  factory HslDoubleColor.hsl(double hue, double saturation, double lightness) =>
      HslDoubleColor(channel1: hue, channel2: saturation, channel3: lightness);

  /// Hue in degrees.
  double get hue => channel1;

  /// Saturation normalized to `[0, 1]`.
  double get saturation => channel2;

  /// Lightness normalized to `[0, 1]`.
  double get lightness => channel3;
}
