part of '../../uni_color_model.dart';

/// CMYK int 8 model of color.
///
/// Channels use the same 0–255 integer range as the other int8 color models.
/// They represent the normalized CMYK fractions scaled by 255.
class CmykInt8Color extends Int8Color
    with CmykIntColorMix, CmykInt8ColorMix
    implements CmykColor {
  const CmykInt8Color({
    super.channelPresentation,
    required super.channel1,
    required super.channel2,
    required super.channel3,
    required super.channel4,
    super.index,
    super.code,
    super.defaultLanguage,
    super.name,
    super.names,
    super.group,
  }) : super(model: ColorModel.cmyk);

  factory CmykInt8Color.cmyk(int c, int m, int y, int k) =>
      CmykInt8Color(channel1: c, channel2: m, channel3: y, channel4: k);
}
