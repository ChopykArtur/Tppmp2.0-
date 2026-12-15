// Zavdannia 3 - analiz symvola

void analyzeChar(String c) {
  String eng = 'abcdefghijklmnopqrstuvwxyz';
  String ukr = 'абвгґдеєжзиіїйклмнопрстуфхцчшщьюя';
  String digits = '0123456789';

  if (digits.contains(c)) {
    print('$c - tse tsyfra');
    return;
  }

  String lower = c.toLowerCase();
  String alphabet;
  if (eng.contains(lower)) {
    alphabet = 'anhliiska';
  } else if (ukr.contains(lower)) {
    alphabet = 'ukrainska';
  } else {
    print('$c - tse ne litera i ne tsyfra');
    return;
  }

  String register;
  if (c == lower) {
    register = 'malyi';
  } else {
    register = 'velykyi';
  }

  print('$c - tse litera, abetka: $alphabet, rehistr: $register');
}

void task3() {
  print('\n--- Zavdannia 3 ---');
  analyzeChar('A');
  analyzeChar('b');
  analyzeChar('Ж');
  analyzeChar('ї');
  analyzeChar('5');
  analyzeChar('!');
}
