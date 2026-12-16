[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/uni_color_model/master/images/warpgogol-mark.png) open engineering

Represent RGB and ARGB colors as typed channel values and convert them between integers, hex strings, channel lists, color objects, and palettes in pure Dart.
The implemented conversion surface is RGB/ARGB int8-centric. Other values in the `ColorModel` enum are model labels, not general color-space conversion implementations.

API fingerprint:

```dart
final color = '0a1b2c'.rgbInt8ToRgbInt8Color;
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

Inspect the installed package version and public API. Use `package:uni_color_model/uni_color_model.dart` typed color objects and conversion extensions instead of ad hoc integer or hex color manipulation where appropriate, while preserving existing behavior. Keep color-model limitations explicit and handle invalid input deliberately. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Normalize RGB hex colors for a design token import:**

```text
Normalize a small collection of RGB hex color strings with `uni_color_model` in a Dart application.

Parse the strings into typed colors, emit both RGB and opaque ARGB hex forms, reject malformed input deliberately, and print a compact before-and-after table. Inspect the installed package version and public API before changing code. Preserve existing behavior and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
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
| `ArgbDoubleColor` / `RgbDoubleColor` | classes | Double-channel RGB forms. |
| `ColorModel` | enum | Model labels including RGB and other color models; inclusion in the enum does not imply implemented conversion. |
| `ColorChannelPresentation` | enum | Controls whether integer channel serialization is hex-oriented or decimal-oriented where supported. |
| `rgbInt8*` / `argbInt8*` extensions | conversion members | Convert RGB/ARGB int8 colors across typed objects, integers, hex strings, and channel lists. |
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

Only RGB/ARGB conversion paths are implemented in practice. CMYK, HSL, HSV, and XYZ appear in the `ColorModel` vocabulary but do not have general conversion implementations.

Hex conversion validates channel count and range for the supported int8 forms. RGB-to-ARGB conversion explicitly adds opaque alpha; ARGB-to-RGB conversion discards alpha.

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
