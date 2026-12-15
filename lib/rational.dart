
class Rational {
  int numerator;
  int denominator;

  Rational(this.numerator, this.denominator) {
    if (denominator == 0) {
      throw ArgumentError('Знаменник не може бути 0');
    }

    if (denominator < 0) {
      numerator = -numerator;
      denominator = -denominator;
    }

    // Скорочення дробу
    int a = numerator.abs();
    int b = denominator;

    while (b != 0) {
      int temp = b;
      b = a % b;
      a = temp;
    }

    numerator ~/= a;
    denominator ~/= a;
  }

  // Додавання
  Rational add(Rational other) {
    return Rational(
      numerator * other.denominator +
          other.numerator * denominator,
      denominator * other.denominator,
    );
  }

  // Віднімання
  Rational subtract(Rational other) {
    return Rational(
      numerator * other.denominator -
          other.numerator * denominator,
      denominator * other.denominator,
    );
  }

  // Множення
  Rational multiply(Rational other) {
    return Rational(
      numerator * other.numerator,
      denominator * other.denominator,
    );
  }

  // Ділення
  Rational divide(Rational other) {
    if (other.numerator == 0) {
      throw ArgumentError('Ділення на нуль');
    }

    return Rational(
      numerator * other.denominator,
      denominator * other.numerator,
    );
  }

  // Порівняння
  int compare(Rational other) {
    int a = numerator * other.denominator;
    int b = other.numerator * denominator;

    return a.compareTo(b);
  }

  // Копіювання
  Rational copy() {
    return Rational(numerator, denominator);
  }

  @override
  String toString() {
    return '$numerator/$denominator';
  }
}
