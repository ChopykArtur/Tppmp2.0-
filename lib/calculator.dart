
import 'rational.dart';

class Calculator {
  // Singleton
  static final Calculator instance = Calculator._();

  Calculator._();

  // Методи класу
  static Rational add(Rational a, Rational b) {
    return a.add(b);
  }

  static Rational subtract(Rational a, Rational b) {
    return a.subtract(b);
  }

  // Методи об'єкта
  Rational multiply(Rational a, Rational b) {
    return a.multiply(b);
  }

  Rational divide(Rational a, Rational b) {
    return a.divide(b);
  }

  // Обчислення виразу з пріоритетом
  Rational calculate(
    List<Rational> numbers,
    List<String> signs,
  ) {
    List<Rational> nums = List.from(numbers);
    List<String> ops = List.from(signs);

    // Спочатку множення і ділення
    int i = 0;

    while (i < ops.length) {
      if (ops[i] == '*' || ops[i] == '/') {
        Rational result;

        if (ops[i] == '*') {
          result = multiply(nums[i], nums[i + 1]);
        } else {
          result = divide(nums[i], nums[i + 1]);
        }

        nums[i] = result;
        nums.removeAt(i + 1);
        ops.removeAt(i);
      } else {
        i++;
      }
    }

    // Потім додавання і віднімання
    Rational result = nums[0];

    for (int j = 0; j < ops.length; j++) {
      if (ops[j] == '+') {
        result = Calculator.add(result, nums[j + 1]);
      } else {
        result = Calculator.subtract(result, nums[j + 1]);
      }
    }

    return result;
  }
}
