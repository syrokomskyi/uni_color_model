library;

import 'dart:math';

import 'package:collection/collection.dart';

import 'src/palette_file_reader_stub.dart'
    if (dart.library.io) 'src/palette_file_reader_io.dart';

part 'src/converters/color_num.dart';
part 'src/converters/color_space.dart';
part 'src/converters/int_8_string_int_hex.dart';
part 'src/converters/int_8.dart';
part 'src/converters/rgb_int_8_color.dart';

part 'src/extensions/double.dart';
part 'src/extensions/int.dart';
part 'src/extensions/list_int.dart';
part 'src/extensions/string.dart';

part 'src/models/argb_double.dart';
part 'src/models/argb_int_8.dart';
part 'src/models/cmyk.dart';
part 'src/models/cmyk_int_8.dart';
part 'src/models/color.dart';
part 'src/models/num_color.dart';
part 'src/models/double.dart';
part 'src/models/hsl_double.dart';
part 'src/models/hsv_double.dart';
part 'src/models/int_8.dart';
part 'src/models/rgb_int_8.dart';
part 'src/models/rgb.dart';
part 'src/models/rgb_double.dart';
part 'src/models/xyz_double.dart';

part 'src/color_channel_presentation.dart';
part 'src/color_model.dart';
part 'src/names.dart';
part 'src/palette.dart';
