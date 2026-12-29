import '../models/course.dart';

const maxCreditUnits = 12;

typedef CgpaSummary = ({int units, int points, double gpa});

CgpaSummary summarise(List<Course> courses) {
  final units = courses.fold(0, (sum, c) => sum + c.units);
  final points = courses.fold(0, (sum, c) => sum + c.gradePoints);
  return (units: units, points: points, gpa: units == 0 ? 0 : points / units);
}

/// Returns an error message, or null when the credit units are valid.
String? validateUnits(String? input) {
  final text = input?.trim() ?? '';
  if (text.isEmpty) return 'Required';
  final units = int.tryParse(text);
  if (units == null) return 'Whole number only';
  if (units < 1 || units > maxCreditUnits) return 'Use 1 to $maxCreditUnits';
  return null;
}

/// Class of degree on the 5-point scale. Check your faculty's boundaries.
String standingFor(CgpaSummary summary) {
  if (summary.units == 0) return 'Not yet rated';
  // Compare the same two decimals that are shown on screen.
  final score = (summary.gpa * 100).round();
  if (score >= 450) return 'First class';
  if (score >= 350) return 'Second class upper';
  if (score >= 240) return 'Second class lower';
  if (score >= 150) return 'Third class';
  if (score >= 100) return 'Pass';
  return 'Below pass';
}
