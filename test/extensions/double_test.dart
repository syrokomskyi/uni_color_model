import 'package:test/test.dart';
import 'package:uni_color_model/uni_color_model.dart';

void main() {
  group('ColorModelDoubleExt', () {
    test('int8ChannelHexColor is one fixed-width byte', () {
      expect(0.0.int8ChannelHexColor, '00');
      expect(1.0.int8ChannelHexColor, 'ff');
    });
  });
}
