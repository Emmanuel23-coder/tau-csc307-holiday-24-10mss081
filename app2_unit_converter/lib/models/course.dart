/// A course and the grading rules, kept apart from the screen for testing.
class Course {
  /// Give either a score (0 to 100) or a letter picked by the user.
  const Course({
    required this.name,
    required this.units,
    this.score,
    this.letter,
  }) : assert(score != null || letter != null);

  final String name;
  final int units;
  final double? score;
  final String? letter;

  String get grade {
    if (letter != null) return letter!;
    final score = this.score!;
    if (score >= 70) return 'A';
    if (score >= 60) return 'B';
    if (score >= 50) return 'C';
    if (score >= 45) return 'D';
    if (score >= 40) return 'E';
    return 'F';
  }

  int get point {
    const points = {'A': 5, 'B': 4, 'C': 3, 'D': 2, 'E': 1, 'F': 0};
    return points[grade]!;
  }
}

int totalUnits(List<Course> courses) {
  return courses.fold(0, (sum, course) => sum + course.units);
}

/// Sum of (units x point) divided by total units.
double calculateGpa(List<Course> courses) {
  final units = totalUnits(courses);
  if (units == 0) return 0;
  final points = courses.fold(0, (sum, c) => sum + c.units * c.point);
  return points / units;
}
