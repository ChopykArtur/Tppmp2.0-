
void task3() {
  print('\nЗавдання 3');

  // 1. Створення словника
  Map<String, String> nDict = {
    '1': 'One',
    '2': 'Two',
    '3': 'Three',
    '4': 'Four',
    '5': 'Five'
  };
  print('1. $nDict');

  // 2. Значення за ключем 3
  print('2. ${nDict['3']}');

  // 3. Значення за позицією 4-го ключа
  String key4 = nDict.keys.elementAt(3);
  print('3. ${nDict[key4]}');

  // 4. Копія словника
  Map<String, String> mNDict = Map.from(nDict);
  print('4. $mNDict');

  // 5. Додавання елементів
  mNDict['6'] = 'Seven';
  mNDict['7'] = 'Six';
  print('5. $mNDict');

  // 6. Оновлення значень
  mNDict.addAll({
    '6': 'Six',
    '7': 'Seven',
    '8': 'Eight'
  });
  print('6. $mNDict');

  // 7. Видалення за ключем 5
  mNDict.remove('5');
  print('7. $mNDict');

  // 8. Видалення за позицією ключа 4
  String removeKey = mNDict.keys.elementAt(3);
  mNDict.remove(removeKey);
  print('8. $mNDict');

  // 9. Відстань між ключами 1 та 7
  List<String> keys = mNDict.keys.toList();
  int distance = keys.indexOf('7') - keys.indexOf('1');
  print('9. $distance');

  // 10. Масив ключів
  List<String> mNDictKeys = mNDict.keys.toList();
  print('10. $mNDictKeys');

  // 11. Масив значень
  List<String> mNDictValues = mNDict.values.toList();
  print('11. $mNDictValues');

  // 12. Кількість елементів
  print('12. ${mNDict.length}');
  print('Ключів: ${mNDictKeys.length}');
  print('Значень: ${mNDictValues.length}');

  // 13. Рядкове представлення
  print('13. ${mNDict.toString()}');
}
