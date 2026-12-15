part of '../uni_color_model.dart';

const MapEquality<String, String> _namesMapEquality =
    MapEquality<String, String>();

/// Names in different languages.
class Names {
  const Names(this.map);

  /// Combine (zip) names as [languageCodes] : [names].
  factory Names.rays(
    List<String> languageCodes,
    List<String> names,
  ) =>
      Names({
        for (var i = 0; i < names.length; ++i)
          if (names[i].isNotEmpty) languageCodes[i]: names[i],
      });

  /// `<language code, name>`
  final Map<String, String> map;

  /// A name by [languageCode].
  String? operator [](String languageCode) => map[languageCode];

  @override
  bool operator ==(Object other) =>
      other is Names && _namesMapEquality.equals(map, other.map);

  @override
  int get hashCode => _namesMapEquality.hash(map);

  @override
  String toString() => map.toString();
}
