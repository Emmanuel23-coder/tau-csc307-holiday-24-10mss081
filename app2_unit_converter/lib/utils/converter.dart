/// The conversion logic, kept apart from the screen so it can be tested.
enum Category { temperature, length, weight }

const Map<Category, List<String>> units = {
  Category.temperature: ['°C', '°F'],
  Category.length: ['m', 'ft', 'cm'],
  Category.weight: ['kg', 'lb'],
};

/// How many metres or kilograms one of each unit is.
const Map<String, double> _factors = {
  'm': 1,
  'ft': 0.3048,
  'cm': 0.01,
  'kg': 1,
  'lb': 0.45359237,
};

double convert(double value, String from, String to) {
  if (from == to) return value;
  if (from == '°C') return value * 9 / 5 + 32;
  if (from == '°F') return (value - 32) * 5 / 9;
  return value * _factors[from]! / _factors[to]!;
}
