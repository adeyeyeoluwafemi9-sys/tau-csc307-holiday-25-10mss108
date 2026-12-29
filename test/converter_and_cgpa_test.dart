import 'package:app2_unit_converter/logic/cgpa.dart';
import 'package:app2_unit_converter/logic/unit_converter.dart';
import 'package:app2_unit_converter/models/course.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const temp = UnitCategory.temperature;
  const length = UnitCategory.length;

  test('converts temperature, length and weight', () {
    expect(convert('100', temp, Unit.celsius, Unit.fahrenheit).value,
        closeTo(212, 1e-9));
    expect(convert('0', temp, Unit.kelvin, Unit.celsius).value,
        closeTo(-273.15, 1e-9));
    expect(convert('1', length, Unit.foot, Unit.centimetre).value,
        closeTo(30.48, 1e-9));
    expect(
        convert('1', UnitCategory.weight, Unit.pound, Unit.gram).value,
        closeTo(453.59237, 1e-9));
  });

  test('handles empty and invalid input', () {
    expect(convert('', length, Unit.metre, Unit.foot),
        (value: null, error: null));
    for (final bad in ['abc', '1,5', 'NaN', 'Infinity', '-1']) {
      expect(convert(bad, length, Unit.metre, Unit.foot).error, isNotNull);
    }
    expect(convert('-274', temp, Unit.celsius, Unit.kelvin).error, isNotNull);
    expect(convert('-459.67', temp, Unit.fahrenheit, Unit.kelvin).error, isNull);
  });

  test('computes a weighted CGPA', () {
    final summary = summarise(const [
      Course(code: 'CSC 307', units: 3, grade: Grade.a),
      Course(code: 'CSC 301', units: 2, grade: Grade.c),
    ]);
    expect((summary.units, summary.points), (5, 21));
    expect(summary.gpa, closeTo(4.2, 1e-9));
  });

  test('handles CGPA edge cases', () {
    expect(summarise(const []).gpa, 0);
    for (final bad in ['', '0', '-2', '2.5', 'two', '13']) {
      expect(validateUnits(bad), isNotNull);
    }
    expect(validateUnits(' 3 '), isNull);
  });

  test('names the class of degree at its boundaries', () {
    String at(double gpa) => standingFor((units: 100, points: 0, gpa: gpa));
    expect(at(4.5), 'First class');
    expect(at(4.49), 'Second class upper');
    expect(at(2.39), 'Third class');
    expect(at(0.99), 'Below pass');
    expect(standingFor(summarise(const [])), 'Not yet rated');
  });
}
