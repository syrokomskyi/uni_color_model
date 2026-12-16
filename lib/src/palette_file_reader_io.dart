import 'dart:convert';
import 'dart:io';

List<List<int>>? readPaletteJsonRows(String path) {
  final file = File(path);
  if (!file.existsSync()) {
    return null;
  }

  final decoded = jsonDecode(file.readAsStringSync());
  if (decoded is! List<dynamic>) {
    throw FormatException('Palette JSON must be a list of rows.', path);
  }

  return decoded
      .map((row) {
        if (row is! List<dynamic>) {
          throw FormatException(
            'Palette rows must be JSON lists of integer channels.',
            row,
          );
        }
        return row
            .map((channel) {
              if (channel is! int) {
                throw FormatException(
                  'Palette channels must be JSON integers.',
                  channel,
                );
              }
              return channel;
            })
            .toList(growable: false);
      })
      .toList(growable: false);
}
