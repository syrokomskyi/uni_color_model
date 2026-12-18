part of '../../uni_color_model.dart';

/// HSV double model of color.
///
/// Hue is expressed in degrees in the range `[0, 360)`. Saturation and value
/// are normalized to `[0, 1]`. HSV is also known as HSB.
class HsvDoubleColor extends DoubleColor {
  const HsvDoubleColor({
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
         model: ColorModel.hsv,
         channel4: 0.0,
         channelRanges: const [
           (0.0, 0.0),
           (0.0, 360.0),
           (0.0, 1.0),
           (0.0, 1.0),
           (0.0, 0.0),
         ],
       );

  factory HsvDoubleColor.hsv(double hue, double saturation, double value) =>
      HsvDoubleColor(channel1: hue, channel2: saturation, channel3: value);

  /// Hue in degrees.
  double get hue => channel1;

  /// Saturation normalized to `[0, 1]`.
  double get saturation => channel2;

  /// Value normalized to `[0, 1]`.
  double get value => channel3;
}
