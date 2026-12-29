/// Each unit converts to and from its category's base unit (°C, m, kg).
enum Unit {
  celsius('Celsius', '°C', 1),
  fahrenheit('Fahrenheit', '°F', 5 / 9, -32),
  kelvin('Kelvin', 'K', 1, -273.15),
  metre('Metre', 'm', 1),
  foot('Foot', 'ft', 0.3048),
  centimetre('Centimetre', 'cm', 0.01),
  kilometre('Kilometre', 'km', 1000),
  kilogram('Kilogram', 'kg', 1),
  pound('Pound', 'lb', 0.45359237),
  gram('Gram', 'g', 0.001);

  const Unit(this.label, this.symbol, this.factor, [this.offset = 0]);

  final String label;
  final String symbol;
  final double factor;
  final double offset;

  double toBase(double value) => (value + offset) * factor;
  double fromBase(double base) => base / factor - offset;
}

enum UnitCategory {
  temperature('Temperature', [Unit.celsius, Unit.fahrenheit, Unit.kelvin]),
  length('Length', [Unit.metre, Unit.foot, Unit.centimetre, Unit.kilometre]),
  weight('Weight', [Unit.kilogram, Unit.pound, Unit.gram]);

  const UnitCategory(this.label, this.units);

  final String label;
  final List<Unit> units;
}

/// Holds a value, an error message, or neither (empty input).
typedef Conversion = ({double? value, String? error});

Conversion convert(String input, UnitCategory category, Unit from, Unit to) {
  final text = input.trim();
  if (text.isEmpty) return (value: null, error: null);

  final number = double.tryParse(text);
  if (number == null || !number.isFinite) {
    return (value: null, error: 'Enter a valid number, such as 12.5');
  }
  final base = from.toBase(number);
  if (category == UnitCategory.temperature) {
    // Small tolerance for floating-point rounding at absolute zero.
    if (base < -273.15 - 1e-9) {
      return (value: null, error: 'That is below absolute zero');
    }
  } else if (number < 0) {
    return (value: null, error: '${category.label} cannot be negative');
  }
  final result = to.fromBase(base);
  if (!result.isFinite) return (value: null, error: 'Number is too large');
  return (value: result, error: null);
}

String formatNumber(double value) {
  final size = value.abs();
  if (size < 1e-9) return '0';
  if (size >= 1e12 || size < 1e-4) return value.toStringAsExponential(4);
  return value.toStringAsFixed(6).replaceFirst(RegExp(r'\.?0+$'), '');
}
