# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

## 1.3.0

### Added

- Added concrete `CmykInt8Color`, `HslDoubleColor`, `HsvDoubleColor`, and `XyzDoubleColor` models with semantic factories and channel accessors.
- Added RGB-centered color-space conversions between RGB/ARGB, HSL, HSV, CMYK, and CIE XYZ, including metadata propagation and chaining through normalized RGB.
- Added normalized-double-to-int8 RGB/ARGB representation conversions with scaling and clipping.

### Changed

- `ArgbInt8Color` now exposes the red/green/blue channel contract and preserves alpha in its hexadecimal string representation.
- Broadened the package description and documentation from RGB/ARGB-only conversion to the implemented color-space conversion surface.

### Fixed

- Restored practical `const` construction for color value types by removing compile-time-incompatible list-length assertions from the shared constructor.
- Corrected normalized double RGB/ARGB conversion to int8 so `[0, 1]` channels scale to `[0, 255]` instead of rounding to only black or full-intensity channels.

## 1.2.0

### Changed

- Narrowed runtime dependency constraints to explicit current-version caret ranges: `collection` `^1.19.1`.
- Removed the direct `wfile` dependency from the color model. Palette file loading now uses a small conditional `dart:io` adapter, keeping the color and palette model compilable for web and WebAssembly targets while preserving the existing `UniPalette.file` API on file-system platforms.

### Fixed

- Non-integer JSON palette channels are rejected deliberately with `FormatException` instead of depending on incidental runtime casts.

## 1.1.1

### Changed

- Rebuilt the README and supporting documentation through `dart_flutter_fresher` according to the Warpgogol documentation standard, including executable conversion examples, RGB/ARGB scope boundaries, palette-file validation contracts, and package-specific agent prompts.
- Corrected the pubspec description so it no longer overclaims general CMYK/HSL/HSV/XYZ conversion support.
- Kept the product-specific analyzer exclusions and dual `master`/`develop` CI branch coverage as Fresher inputs.

## 1.1.0

### Changed

- Raised the minimum Dart SDK constraint to `>=3.14.0 <4.0.0` for the current runtime dependency line.
- Updated runtime dependency constraints to the maximum resolvable line: `collection` `>=1.19.1 <=3.0.0`.
- Updated fleet-internal dependency constraints to the new published line: `wfile` `^1.1.0`.
- Updated development dependency constraints: `test` `^1.34.0`.
- Adopted private named initializing formals and removed a redundant non-null assertion while preserving the public constructor API.

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Narrowed the `wfile` constraint to the 1.x stabilization line for publication, preventing mixed 0.x/1.x resolution across the fleet API surface.
- Corrected repository and documentation links to the current GitHub namespace and `warpgogol.com` publisher.
- Unified hexadecimal string normalization across validators and converters, including optional `#`, whitespace, mixed case, and documented RGB shorthand forms.
- Refreshed `wfile`, aligned CI with active branches and the strict analyzer gate, and rewrote converter documentation around executable APIs.

### Fixed

- Opaque and explicit alpha are preserved when loading RGB/ARGB palette files.
- Malformed rows and out-of-range channels now receive deliberate validation.
- Malformed hexadecimal input now throws `FormatException`; missing channels no longer return sentinel `-1` values.
- Restored value-object semantics for `UniColor` and `Names`: deep equality, stable hash codes, effective multilingual names, and accurate `hasName` behavior.
- Corrected single-channel double-to-hex formatting and removed dead redesign residue.

## 0.2.2

### Fixed

- Rollback-forward: restored the full typed-color API surface of 0.2.0 (`RgbInt8Color`, `ArgbInt8Color`, `Cmyk`, converters, extensions) that 0.2.1 inadvertently dropped.
- Kept modern dependency constraints: `wfile` ^0.5.4 and `lints` 6.x.

### CI/Infra

- The incomplete channel-model redesign continues on the `redesign-5channel` branch toward a future 0.3.0.

## 0.2.1

### CI/Infra

- Upgraded dependency constraints to `wfile` ^0.5.4 and `lints` 6.x so downstream consumers were not pinned to wfile 0.4.x.

## 0.2.0

### Added

- Provided converters and extractors for `UniColor<int>`.
- Added name, license, and source metadata to `UniPalette`.
- Implemented `RgbColor`.
- Introduced `channel4` for CMYK and ACMYK representation.
- Introduced `UniColor<num>` to generalize integer and double channels.
- Introduced interfaces and mixins for color models.
- Introduced `UniColor.copyWith()`.
- Introduced a tone bit-depth model and standardized converter names.

### Changed

- Moved the `UniColor` converter to an extension.
- Completed the `UniPalette.iterableInt` refactor using the intended 5-channel layout.
- Optimized `RgbInt8ColorMix.int24` and ARGB/RGB integer conversion helpers.
- Removed redundant int4/int10 color classes during converter development.
- Restricted null in the `ArgbInt8Color.argb()` factory.

### Fixed

- Fixed mathematical operations for `UniColor`.
- Made `normalizedNameColor` omit special symbols.

### CI/Infra

- Added more than 50 tests and unskipped both palette tests.

## 0.1.0

### Added

- Initial release, separated from `uni_color_name`.
