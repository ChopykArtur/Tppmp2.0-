
void task4() {
  print('\nЗавдання 4');

  // 1-2. Змінні без значень
  int? integerNumber;
  double? decimalNumber;

  print('1. $integerNumber');
  print('2. $decimalNumber');

  // 3. Присвоєння значення
  integerNumber = 12;
  print('3. $integerNumber');

  // 4. Збільшення числа
  int number = integerNumber ?? 0;
  int oldNumber = number;

  for (int i = 0; i < oldNumber; i++) {
    number++;
  }

  integerNumber = number;
  print('4. $integerNumber');

  // 5. Зміна знака
  number = -number;
  integerNumber = number;
  print('5. $integerNumber');

  // 6. Перетворення на double
  decimalNumber = number.toDouble();
  print('6. $decimalNumber');

  // 7. Пара значень
  List<num?>? pairOfValues = [
    integerNumber,
    decimalNumber
  ];

  print('7. $pairOfValues');

  // 8. Перевірка цілого числа
  if (pairOfValues[0] != null) {
    print('8. ${pairOfValues[0]}');
  }

  // 9. Перевірка дробового числа
  if (pairOfValues[1] != null) {
    print('9. ${pairOfValues[1]}');
  }

  // 10. Перевірка decimalNumber
  if (decimalNumber != null) {
    print('10. $decimalNumber');
  }
}
 