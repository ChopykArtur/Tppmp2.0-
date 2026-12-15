// Zavdannia 1 - faktorial

int factorial(int n) {
  int result = 1;
  for (int i = 2; i <= n; i++) {
    result = result * i;
  }
  return result;
}

void task1() {
  print('--- Zavdannia 1 ---');
  print('0! = ${factorial(0)}');
  print('5! = ${factorial(5)}');
  print('10! = ${factorial(10)}');
}
