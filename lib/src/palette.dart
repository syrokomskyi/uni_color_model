part of '../uni_color_model.dart';

bool _isInt8ArgbChannelDepths(List<int> channelDepths) =>
    const ListEquality<int>().equals(channelDepths, const [8, 8, 8, 8]);

/// A palette with colors [UniColor].
/// See structures into the `README`.
/// [T] is a type for [UniColor].
class UniPalette<T> {
  const UniPalette(
    this.list, {
    this.name = '',
    this.license = '',
    this.source = '',
  }) : assert(list.length > 1, 'The palette must contain 2 or more colors.');

  /// Constructing from [File].
  /// See [UniPalette.iterable].
  factory UniPalette.file(
    String path,
    ColorModel model, {
    List<int> channelDepths = const [8, 8, 8, 8],
  }) {
    if (model != ColorModel.rgb) {
      throw UnimplementedError('$model');
    }
    if (!_isInt8ArgbChannelDepths(channelDepths)) {
      throw UnimplementedError('Channel depths `$channelDepths`.');
    }

    final l = WFile(path).readAsJsonListListT<int>();
    if (l == null) {
      throw ArgumentError('The file `$path` not found.');
    }

    final list = l.map((c) {
      if (c.length != 3 && c.length != 4) {
        throw FormatException(
          'Palette rows must contain 3 RGB or 4 ARGB int8 channels.',
          c,
        );
      }
      if (c.any((channel) => channel < 0 || channel > 255)) {
        throw FormatException(
          'Palette channels must be in the inclusive range 0..255.',
          c,
        );
      }

      final hasAlpha = c.length == 4;
      final pc = hasAlpha ? c : [0xff, ...c];
      return pc.argbInt8ToArgbInt8;
    });

    return UniPalette.iterableInt(list, model);
  }

  /// Constructing from [Iterable<int>].
  factory UniPalette.iterableInt(
    Iterable<int> iterable,
    ColorModel model, {
    List<int> channelDepths = const [8, 8, 8, 8],
  }) {
    if (model != ColorModel.rgb) {
      throw UnimplementedError('$model');
    }
    if (!_isInt8ArgbChannelDepths(channelDepths)) {
      throw UnimplementedError('Channel depths `$channelDepths`.');
    }

    final values = iterable.toList(growable: false);
    if (values.length < 2) {
      throw ArgumentError(
        'The palette should contain 2 or more colors.'
        ' We have: ${values.length} $values',
      );
    }

    final list = [
      for (final v in values) v.argbInt8ToArgbInt8Color,
    ] as List<UniColor<T>>;

    return UniPalette(list);
  }

  /// Name of palette.
  final String name;

  /// License of palette.
  final String license;

  /// Source of palette.
  final String source;

  /// List of all colors.
  final List<UniColor<T>> list;

  ColorModel get model => list.first.model;

  /// Number of colors.
  int get count => list.length;

  /// Color by name.
  UniColor<T>? operator [](String colorName) =>
      list.firstWhereOrNull((c) => c.hasName && c.name == colorName);

  @override
  String toString() => 'Palette "$name" contains $count colors.';
}
