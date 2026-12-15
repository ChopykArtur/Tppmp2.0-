
void task3() {
  print('\nЗавдання 3');

  String text =
      'Hello World. This is Swift programming language';

  // 1. Довжина рядка
  print('1. ${text.length}');

  // 2. Заміна символів
  String changed = text.replaceAll('i', 'u');
  print('2. $changed');

  // 3. Видалення символів
  List<String> letters = text.split('');
  letters.removeAt(9);
  letters.removeAt(6);
  letters.removeAt(3);
  print('3. ${letters.join()}');

  // 4. Додавання тексту
  print('4. $text (modified)');

  // 5. Перевірка порожнього рядка
  print('5. ${text.isEmpty}');

  // 6. Додавання крапки
  print('6. $text.');

  // 7. Початок рядка
  print('7. ${text.startsWith('Hello')}');

  // 8. Кінець рядка
  print('8. ${text.endsWith('world.')}');

  // 9. Вставка дефіса
  String newText =
      '${text.substring(0, 10)}-${text.substring(10)}';
  print('9. $newText');

  // 10. Заміна слів
  print('10. ${changed.replaceAll('Thus us', 'It is')}');

  // 11. Виведення символів
  print('11. ${text[9]}, ${text[14]}');

  // 12. Частина рядка
  print('12. ${text.substring(9, 14)}');
}
