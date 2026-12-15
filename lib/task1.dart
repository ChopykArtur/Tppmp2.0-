
import 'dart:io';
import 'rational.dart';
import 'calculator.dart';

// Введення цілого числа
int readNumber(String message, {bool denominator = false}) {
  while (true) {
    stdout.write(message);
    String? input = stdin.readLineSync();

    if (input == null) {
      exit(0);
    }

    int? number = int.tryParse(input.trim());

    if (number == null) {
      print('Введіть ціле число!');
      continue;
    }

    if (denominator && number == 0) {
      print('Знаменник не може бути 0!');
      continue;
    }

    return number;
  }
}

// Введення дробу
Rational readFraction(String name) {
  print('\n$name');

  int a = readNumber('Чисельник: ');
  int b = readNumber('Знаменник: ', denominator: true);

  return Rational(a, b);
}

// Введення операції
String readOperation() {
  while (true) {
    stdout.write('Операція (+, -, *, /): ');
    String? op = stdin.readLineSync();

    if (op == '+' || op == '-' || op == '*' || op == '/') {
      return op!;
    }

    print('Неправильна операція!');
  }
}

void task1() {
  Calculator calc = Calculator.instance;

  while (true) {
    print('\n=== Калькулятор раціональних чисел ===');
    print('1. Арифметичні операції');
    print('2. Вираз з пріоритетом');
    print('3. Порівняння дробів');
    print('4. Копіювання дробу');
    print('5. Перевірка Singleton');
    print('0. Вихід');

    stdout.write('\nВаш вибір: ');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        // Основні арифметичні операції
        Rational a = readFraction('Перший дріб');
        Rational b = readFraction('Другий дріб');

        print('\nДодавання: ${Calculator.add(a, b)}');
        print('Віднімання: ${Calculator.subtract(a, b)}');
        print('Множення: ${calc.multiply(a, b)}');

        try {
          print('Ділення: ${calc.divide(a, b)}');
        } catch (e) {
          print('Помилка: ділення на нуль');
        }
        break;

      case '2':
        // Обчислення виразу з пріоритетом
        int count = readNumber('Кількість дробів: ');

        if (count < 2) {
          print('Потрібно мінімум 2 дроби');
          break;
        }

        List<Rational> numbers = [];
        List<String> signs = [];

        for (int i = 0; i < count; i++) {
          numbers.add(readFraction('Дріб ${i + 1}'));

          if (i < count - 1) {
            signs.add(readOperation());
          }
        }

        String expression = numbers[0].toString();

        for (int i = 0; i < signs.length; i++) {
          expression += ' ${signs[i]} ${numbers[i + 1]}';
        }

        print('\nВираз: $expression');

        try {
          Rational result = calc.calculate(numbers, signs);
          print('Результат: $result');
        } catch (e) {
          print('Помилка: ділення на нуль');
        }
        break;

      case '3':
        // Порівняння дробів
        Rational a = readFraction('Перший дріб');
        Rational b = readFraction('Другий дріб');

        int result = a.compare(b);

        if (result > 0) {
          print('$a > $b');
        } else if (result < 0) {
          print('$a < $b');
        } else {
          print('$a = $b');
        }
        break;

      case '4':
        // Копіювання об'єкта
        Rational a = readFraction('Введіть дріб');
        Rational b = a.copy();

        print('\nОригінал: $a');
        print('Копія: $b');

        print('Різні об\'єкти: ${!identical(a, b)}');

        // Змінюємо тільки копію
        b.numerator = readNumber(
          'Новий чисельник копії: ',
        );

        print('Оригінал після зміни: $a');
        print('Копія після зміни: $b');
        break;

      case '5':
        // Перевірка Singleton
        Calculator a = Calculator.instance;
        Calculator b = Calculator.instance;

        print('\nОдин об\'єкт: ${identical(a, b)}');
        break;

      case '0':
        print('Програму завершено');
        return;

      default:
        print('Неправильний вибір!');
    }
  }
}
