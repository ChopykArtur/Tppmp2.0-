
void task2() {
  print('\nЗавдання 2');

  // 1. Створення множини
  Set<String> chSet = {'a', 'b', 'c', 'd'};
  print('1. $chSet');

  // 2. Копія множини
  Set<String> mChSet = {...chSet};
  print('2. $mChSet');

  // 3. Кількість елементів
  print('3. ${mChSet.length}');

  // 4. Додати e
  mChSet.add('e');
  print('4. $mChSet');

  // 5. Сортування
  List<String> srtChSet = mChSet.toList()..sort();
  print('5. $srtChSet');

  // 6. Видалити f
  bool removedF = mChSet.remove('f');
  print('6. $removedF');

  // 7. Видалити d за індексом
  int indexD = mChSet.toList().indexOf('d');
  mChSet.remove(mChSet.elementAt(indexD));
  print('7. $mChSet');

  // 8. Відстань до символа a
  print('8. ${mChSet.toList().indexOf('a')}');

  // 9. Додати a
  mChSet.add('a');
  print('9. $mChSet');

  // 10. Створити дві множини
  Set<String> aSet = {'One', 'Two', 'Three', '1', '2'};
  Set<String> bSet = {'1', '2', '3', 'One', 'Two'};
  print('10. $aSet, $bSet');

  // 11. Спільні елементи
  print('11. ${aSet.intersection(bSet)}');

  // 12. Унікальні елементи
  print('12. ${aSet.difference(bSet)}');
  print('12. ${bSet.difference(aSet)}');

  // 13. Неспрільні елементи
  Set<String> difference =
      aSet.difference(bSet).union(bSet.difference(aSet));
  print('13. $difference');

  // 14. Об'єднання множин
  print('14. ${aSet.union(bSet)}');

  // 15. Нові множини
  Set<int> xSet = {2, 3, 4};
  Set<int> ySet = {1, 2, 3, 4, 5, 6};
  Set<int> zSet = {3, 4, 2};
  Set<int> x1Set = {5, 6, 7};

  print('15. $xSet, $ySet, $zSet, $x1Set');

  // 16. Перевірка підмножин
  print('16. ${ySet.containsAll(xSet)}');
  print('16. ${xSet.containsAll(ySet)}');

  // 17. Перевірка надмножин
  print('17. ${xSet.containsAll(ySet)}');
  print('17. ${ySet.containsAll(xSet)}');

  // 18. Рівність множин
  bool equal = xSet.length == zSet.length &&
      xSet.containsAll(zSet);
  print('18. $equal');

  // 19. Строга підмножина
  print('19. ${zSet.containsAll(xSet) && !equal}');

  // 20. Строга надмножина
  print('20. ${xSet.containsAll(zSet) && !equal}');
}
