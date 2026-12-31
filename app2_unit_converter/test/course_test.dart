import 'package:app2_unit_converter/models/course.dart';
import 'package:flutter_test/flutter_test.dart';

Course course(int units, double score) {
  return Course(name: 'Test', units: units, score: score);
}

void main() {
  test('gives the right grade at each boundary', () {
    expect(course(1, 70).grade, 'A');
    expect(course(1, 60).grade, 'B');
    expect(course(1, 50).grade, 'C');
    expect(course(1, 45).grade, 'D');
    expect(course(1, 40).grade, 'E');
    expect(course(1, 39).grade, 'F');
  });

  test('calculates CGPA using credit units', () {
    final courses = [course(3, 75), course(2, 55)];
    expect(totalUnits(courses), 5);
    expect(calculateGpa(courses), closeTo(4.2, 0.001));
  });

  test('CGPA is zero when there are no courses', () {
    expect(calculateGpa([]), 0);
  });
}
