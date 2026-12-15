
void task1() {
  print('\nЗавдання 1');

  // 1. Числа Фібоначчі
  List<int> fibArray = [0, 1, 1, 2, 3, 5, 8, 13, 21, 34];
  print('1. $fibArray');

  // 2. Зворотний порядок
  List<int> revArray = fibArray.reversed.toList();
  print('2. $revArray');

  // 3. Прості числа до 100
  List<int> snglArray = [
    2, 3, 5, 7, 11, 13, 17, 19, 23, 29,
    31, 37, 41, 43, 47, 53, 59, 61, 67, 71,
    73, 79, 83, 89, 97
  ];
  print('3. $snglArray');

  // 4. Кількість елементів
  print('4. ${snglArray.length}');

  // 5. Десятий елемент
  print('5. ${snglArray[9]}');

  // 6. Елементи від 15 до 20
  print('6. ${snglArray.sublist(14, 20)}');

  // 7. Масив із 10 однакових чисел
  List<int> rptArray = List.filled(10, snglArray[9]);
  print('7. $rptArray');

  // 8. Непарні числа
  List<int> oddArray = [1, 3, 5, 7, 9];
  print('8. $oddArray');

  // 9. Додати 11
  oddArray.add(11);
  print('9. $oddArray');

  // 10. Додати 15, 17, 19
  oddArray.addAll([15, 17, 19]);
  print('10. $oddArray');

  // 11. Вставити 13 між 11 та 15
  oddArray.insert(6, 13);
  print('11. $oddArray');

  // 12. Видалити елементи від 5 до 8 (невключно)
  oddArray.removeRange(4, 7);
  print('12. $oddArray');

  // 13. Видалити останній елемент
  int last = oddArray.removeLast();
  print('13. $last');

  // 14. Замінити елементи на 2, 3, 4
  oddArray.replaceRange(1, oddArray.length, [2, 3, 4]);
  print('14. $oddArray');

  // 15. Видалити число 3
  oddArray.remove(3);
  print('15. $oddArray');

  // 16. Перевірити наявність числа 3
  print('16. ${oddArray.contains(3)}');

  // 17. Рядкове представлення
  print('17. ${oddArray.toString()}');
}
