import 'package:app2_unit_converter/utils/converter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('converts temperature both ways', () {
    expect(convert(100, '°C', '°F'), 212);
    expect(convert(32, '°F', '°C'), 0);
  });

  test('converts length', () {
    expect(convert(1, 'm', 'cm'), closeTo(100, 0.001));
    expect(convert(1, 'ft', 'm'), closeTo(0.3048, 0.0001));
  });

  test('converts weight', () {
    expect(convert(1, 'kg', 'lb'), closeTo(2.2046, 0.001));
  });
}
