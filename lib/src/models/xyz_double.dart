part of '../../uni_color_model.dart';

/// CIE XYZ double model of color.
///
/// Values use the sRGB/D65 white-normalized scale in which white is close to
/// `(0.95047, 1.0, 1.08883)`. Conversion to RGB uses the standard sRGB matrix
/// and clips out-of-gamut RGB channels to the displayable `[0, 1]` range.
class XyzDoubleColor extends DoubleColor {
  const XyzDoubleColor({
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
         model: ColorModel.xyz,
         channel4: 0.0,
         channelRanges: const [
           (0.0, 0.0),
           (0.0, 0.95047),
           (0.0, 1.0),
           (0.0, 1.08883),
           (0.0, 0.0),
         ],
       );

  factory XyzDoubleColor.xyz(double x, double y, double z) =>
      XyzDoubleColor(channel1: x, channel2: y, channel3: z);

  /// CIE X tristimulus value.
  double get x => channel1;

  /// CIE Y tristimulus value.
  double get y => channel2;

  /// CIE Z tristimulus value.
  double get z => channel3;
}
