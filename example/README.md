# Example

This example demonstrates `uni_color_model` in a single-file Dart program: an integer RGB color converted to typed form, inspected through public getters, converted to HSL and CMYK, and round-tripped back to RGB.

## Prerequisites

- A Dart SDK matching the package constraint in `pubspec.yaml`.
- Package dependencies installed in the repository root.

## Run

From the package repository root:

```sh
dart pub get
dart run example/main.dart
```

Expected output:

```text
1805db
false
Red channel: #18
HSL hue: 245
CMYK: e3f90024
HSL round trip: 1805db
```
