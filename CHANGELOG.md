# Changelog

All notable changes to the project `UniColorModel` will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## Unreleased

- Preserved opaque and explicit alpha when loading RGB/ARGB palette files, with deliberate validation for malformed rows and out-of-range channels.
- Unified hexadecimal string normalization across validators and converters, including optional `#`, whitespace, mixed case, and documented RGB shorthand forms; malformed input now throws `FormatException` and missing channels no longer return sentinel `-1` values.
- Restored value-object semantics for `UniColor` and `Names`: deep equality, stable hash codes, effective multilingual names, and accurate `hasName` behavior.
- Corrected single-channel double-to-hex formatting, removed dead redesign residue, aligned CI with the active branches and strict analyzer gate, refreshed `wfile`, and rewrote converter documentation around executable APIs.

## 0.2.2

- Rollback-forward: restored the full typed-color API surface of 0.2.0 (`RgbInt8Color`, `ArgbInt8Color`, `Cmyk`, converters, extensions) that 0.2.1 inadvertently dropped. 0.2.1 shipped an incomplete channel-model redesign and broke downstream consumers; the redesign continues on the `redesign-5channel` branch toward a future 0.3.0. Dependency constraints stay modern: `wfile` ^0.5.4 (xml 7 / mime 2 line), `lints` 6.x.

## 0.2.1

- Upgraded dependency constraints: `wfile` ^0.5.4 (accepts the xml 7 / mime 2 line), `lints` 6.x. Published constraint no longer pins downstream consumers to wfile 0.4.x.

## 0.2.0
- Completed the unfinished upstream refactor of `UniPalette.iterableInt`: the author's tests encode the intended 5-channel layout (RGB right-aligned as `[0, 0, r, g, b]`, the packed alpha byte being a packing artifact), and both palette tests now run unskipped: 65/65 green.

- Provided converters and extractors for `UniColor<int>`.
- Provided name, license and source to `UniPalette`.
- Implemented `RgbColor`.
- Introduced `channel4` for representation CMYK and ACMYK model.
- Introduced `UniColor<num>` for generalization the colors with `int` and `double` channels.
- Introduced interfaces and mixins for color models. All tests passed.
- Introduced `UniColor.copyWith()`. Refactoring.
- `normalizedNameColor` without special symbols.

- Moved `UniColor` converter to extension.
- Moved some TODOs to the project [UniColorPalette](https://github.com/signmotion/uni_color_palette).

- Updated a thoughts about color converters in `README`.
- Introduced a tone `num bits`. See `README`.
- Standardaized the names for color converters.
- Noted converters and extractors.

- Optimized `RgbInt8ColorMix.int24`.
- Optimized `argbInt8ToArgbInt8` and `argbInt8ToRgbInt8` for `List<int>`.

- Fixed mathematics operations for `UniColor`.

- Removed the color classes for bit depths `int 4` and `int 10`. Reason: Avoid unnecessary duplication during the development phase of converters.
- Restricted a `null` for `ArgbInt8Color.argb()` factory.

- Upgraded dependencies.

- Provided 50+ tests.

## 0.1.0

- Initial release. Separated from [UniColorName](https://github.com/signmotion/uni_color_name).
