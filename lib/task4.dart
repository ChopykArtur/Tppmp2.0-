// Zavdannia 4 - analiz riadka

void analyzeString(String text) {
  Map<String, int> count = {};

  for (int i = 0; i < text.length; i++) {
    String c = text[i];
    if (count.containsKey(c)) {
      count[c] = count[c]! + 1;
    } else {
      count[c] = 1;
    }
  }

  print('Symvol | Kilkist');
  for (String c in count.keys) {
    print("'$c'    | ${count[c]}");
  }
}

void task4() {
  print('\n--- Zavdannia 4 ---');
  print('Riadok: hello world');
  analyzeString('hello world');
}
