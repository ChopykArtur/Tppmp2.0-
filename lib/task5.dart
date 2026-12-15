// Zavdannia 5 - kalkuliator

import 'dart:io';

int add(int a, int b) {
  return a + b;
}

int sub(int a, int b) {
  return a - b;
}

int mul(int a, int b) {
  return a * b;
}

int mod(int a, int b) {
  return a % b;
}

// stepin cherez tsykl
int pow(int a, int b) {
  int result = 1;
  for (int i = 0; i < b; i++) {
    result = result * a;
  }
  return result;
}

// kalkuliator pryimaie dva chysla i operatsiiu
int calculator(int a, int b, Function operation) {
  return operation(a, b);
}

// meniu - tilky vybyraie operatsiiu
Function menu(int choice) {
  if (choice == 1) {
    return add;
  } else if (choice == 2) {
    return sub;
  } else if (choice == 3) {
    return mul;
  } else if (choice == 4) {
    return mod;
  } else {
    return pow;
  }
}

void task5() {
  print('\n--- Zavdannia 5 ---');

  stdout.write('Vvedit pershe chyslo: ');
  int a = int.parse(stdin.readLineSync()!);
  stdout.write('Vvedit druhe chyslo: ');
  int b = int.parse(stdin.readLineSync()!);

  List<String> names = ['', '+', '-', '*', '%', '^'];

  for (int i = 1; i <= 5; i++) {
    Function operation = menu(i);
    if (i == 4 && b == 0) {
      print('$a % $b = na 0 dilyty ne mozhna');
    } else {
      print('$a ${names[i]} $b = ${calculator(a, b, operation)}');
    }
  }
}
