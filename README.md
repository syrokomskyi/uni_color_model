[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/uni_color_model/master/images/warpgogol-mark.png) open engineering

Represent RGB/ARGB, CMYK, HSL, HSV, and CIE XYZ colors as typed channel values and convert them between color spaces, integers, hex strings, channel lists, color objects, and palettes in pure Dart.
RGB is the color-space conversion hub. HSL, HSV, CMYK, and XYZ convert through normalized RGB; CMYK is 8-bit precision, XYZ-to-RGB clips out-of-gamut channels, and alpha is discarded when converting into those models.

API fingerprint:

```dart
final color = '0a1b2c'.rgbInt8ToRgbInt8Color;
final hsl = color.hslDoubleColor;
final argbHex = color.argbInt8StringIntHex;
final palette = UniPalette<int>.iterableInt(
  [0xff000000, 0xffffffff],
  ColorModel.rgb,
);
```

[![Pub version](https://img.shields.io/pub/v/uni_color_model.svg)](https://pub.dev/packages/uni_color_model)
[![CI](https://github.com/syrokomskyi/uni_color_model/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/uni_color_model/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/uni_color_model)](https://pub.dev/packages/uni_color_model/score)

[pub.dev](https://pub.dev/packages/uni_color_model) | [API reference](https://pub.dev/documentation/uni_color_model/latest/) | [Repository](https://github.com/syrokomskyi/uni_color_model) | [License](https://github.com/syrokomskyi/uni_color_model/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add the Dart package `uni_color_model` to this project.

Inspect the installed package version and public API. Use `package:uni_color_model/uni_color_model.dart` typed color objects and conversion extensions instead of ad hoc integer, hex, or color-space manipulation where appropriate, while preserving existing behavior. Keep normalized-channel, precision, alpha-loss, and palette-input limitations explicit and handle invalid input deliberately. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Normalize RGB hex colors for a design token import:**

```text
Normalize a small collection of RGB hex color strings with `uni_color_model` in a Dart application.

Parse the strings into typed colors, emit RGB, opaque ARGB, HSL, and CMYK forms, reject malformed input deliberately, and print a compact before-and-after table. Inspect the installed package version and public API before changing code. Preserve existing behavior and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
```

### Deterministic setup

Install the package:

```sh
dart pub add uni_color_model
```

Import it:

```dart
import 'package:uni_color_model/uni_color_model.dart';
```

Parse an RGB hex string and convert it to ARGB hex:

```dart
final color = '0a1b2c'.rgbInt8ToRgbInt8Color;
print(color.argbInt8StringIntHex);
```

```text
ff0a1b2c
```

## Capability map

The package separates a typed color value from its serialized representations. Conversions are extension methods rather than a hidden global registry.

| Member | Kind | Description |
| --- | --- | --- |
| `UniColor<T>` | class | Structural color value with model, channels, channel depths, index, code, localized names, and palette grouping metadata. |
| `NumColor<T>` / `Int8Color` | classes | Numeric color specializations; `Int8Color` fixes five channels to 8-bit ranges. |
| `ArgbInt8Color` / `RgbInt8Color` | classes | Concrete typed RGB colors with optional alpha in the ARGB form. |
| `ArgbDoubleColor` / `RgbDoubleColor` | classes | Normalized double-channel RGB forms. |
| `CmykInt8Color` | class | Concrete CMYK color whose normalized cyan, magenta, yellow, and black fractions are scaled to 8-bit channels. |
| `HslDoubleColor` / `HsvDoubleColor` | classes | Hue-saturation-lightness and hue-saturation-value colors with hue in degrees and normalized non-hue channels. |
| `XyzDoubleColor` | class | CIE XYZ color using the sRGB/D65 white-normalized scale. |
| `ColorModel` | enum | Model labels for RGB, CMYK, HSL, HSV, XYZ, and unspecified values. |
| `ColorChannelPresentation` | enum | Controls whether integer channel serialization is hex-oriented or decimal-oriented where supported. |
| `rgbInt8*` / `argbInt8*` extensions | conversion members | Convert RGB/ARGB int8 colors across typed objects, integers, hex strings, and channel lists. |
| `hslDoubleColor` / `hsvDoubleColor` / `cmykInt8Color` / `xyzDoubleColor` | conversion members | Convert RGB colors into the supported color spaces; inverse conversions return normalized double or int8 RGB and can chain through RGB to other spaces. |
| `hex` and string normalization extensions | helpers | Normalize and serialize supported hex channel representations. |
| `Names` | class | Localized color-name map used by palette entries. |
| `UniPalette<T>` | class | A named/list-based color palette with lookup, count, source, license, iterable construction, and JSON-list file loading for RGB int8 data. |

Generated API documentation is the exact member inventory; this map defines the intended use surface.

## Usage

The examples assume the import:

```dart
import 'package:uni_color_model/uni_color_model.dart';
```

### Convert hex strings

```dart
final rgb = '0a1b2c'.rgbInt8ToRgbInt8Color;
print(rgb.rgbInt8StringIntHex);
print(rgb.argbInt8StringIntHex);
```

```text
0a1b2c
ff0a1b2c
```

RGB-to-ARGB conversion adds an opaque `0xff` alpha channel.

### Convert color spaces

RGB colors convert to HSL, HSV, CMYK, and CIE XYZ. Inverse conversions return normalized double RGB or int8 RGB; chain through RGB for conversions such as HSL to HSV.

```dart
final red = 'ff0000'.rgbInt8ToRgbInt8Color;
final hsl = red.hslDoubleColor;
final cmyk = red.cmykInt8Color;

print(hsl.lightness);
print(cmyk.int32Hex);
print(hsl.rgbInt8Color.rgbInt8StringIntHex);
```

```text
0.5
00ffff00
ff0000
```

HSL and HSV hue is expressed in degrees and normalized during conversion. Their saturation, lightness, and value channels are normalized to `[0, 1]`. CMYK channels are normalized fractions scaled to `[0, 255]`. XYZ uses the sRGB/D65 matrix and white-normalized scale.

### Convert integers and channel lists

```dart
final color = 0x1805db.rgbInt8ToRgbInt8Color;
print(color.int24Hex);
print(color.rgbInt8ListIntBits);
```

```text
1805db
[24, 5, 219]
```

### Convert normalized double RGB

`RgbDoubleColor` and `ArgbDoubleColor` use normalized `[0, 1]` channels. Their int8 conversion members scale those channels to `[0, 255]`:

```dart
const orange = RgbDoubleColor(channel1: 1, channel2: 0.5, channel3: 0);
print(orange.rgbInt8StringIntHex);
```

```text
ff8000
```

### Construct a palette in memory

```dart
final palette = UniPalette<int>.iterableInt(
  [0xff000000, 0xffffffff],
  ColorModel.rgb,
);
print(palette.count);
```

```text
2
```

A palette must contain at least two colors.

### Load a palette file

`UniPalette.file` reads a JSON list of rows on platforms with file-system access. Each row must contain either three RGB int8 channels or four ARGB int8 channels; three-channel rows become opaque colors.

```dart
final palette = UniPalette<int>.file(
  'colors.json',
  ColorModel.rgb,
);
```

File I/O is available only when `dart:io` is available. Web and WebAssembly consumers can use the in-memory constructors with palette data loaded through their own platform channel; validate input data before relying on it as a trusted palette.

## Contracts and limitations

The package is pure Dart and runs wherever the Dart SDK runs, including web and WebAssembly targets. Only `UniPalette.file` is platform-specific because file-system access requires `dart:io`; in-memory palette construction remains platform-neutral.

RGB is the conversion hub. RGB/ARGB colors convert to HSL, HSV, CMYK, and CIE XYZ; those models convert back to normalized double RGB or int8 RGB and can chain through RGB to one another. Alpha is outside those four color models and is discarded when converting from ARGB.

HSL and HSV use hue in degrees, normalized saturation, and normalized lightness/value. CMYK uses normalized fractions scaled to 8-bit integer channels, so CMYK round trips are limited to 8-bit precision. XYZ uses the standard sRGB/D65 matrix; converting out-of-gamut XYZ values to RGB clips channels to the displayable `[0, 1]` range.

`RgbDoubleColor` and `ArgbDoubleColor` interpret channels as normalized `[0, 1]` values. Their int8 conversion members scale channels and clip out-of-range values. Hex conversion validates channel count and range for the supported int8 forms. RGB-to-ARGB conversion explicitly adds opaque alpha; ARGB-to-RGB conversion discards alpha.

`UniColor` equality is structural. It includes channel metadata, names, indexes, codes, and grouping, not only the numeric channel values. Use targeted channel comparisons when metadata should be ignored.

`UniPalette.file` currently supports RGB/ARGB int8 JSON rows only. Palette data validation is deliberate: invalid row lengths and out-of-range channels throw `FormatException`.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

The workflow does not measure coverage, test the lower Dart SDK bound, or run matrix builds across operating systems.

See [Dart CI](https://github.com/syrokomskyi/uni_color_model/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/uni_color_model/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/uni_color_model/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/uni_color_model/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/uni_color_model/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/uni_color_model/master/images/warpgogol-mark.png) open engineering
