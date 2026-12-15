// Zavdannia 2 - sortuvannia masyvu

// za zamovchuvanniam sortuiemo bulbashkoiu
void sortArray(List<int> arr, {String method = 'bubble'}) {
  if (method == 'bubble') {
    // bulbashka
    for (int i = 0; i < arr.length - 1; i++) {
      for (int j = 0; j < arr.length - 1 - i; j++) {
        if (arr[j] > arr[j + 1]) {
          int temp = arr[j];
          arr[j] = arr[j + 1];
          arr[j + 1] = temp;
        }
      }
    }
  } else if (method == 'selection') {
    // vyborom
    for (int i = 0; i < arr.length - 1; i++) {
      int min = i;
      for (int j = i + 1; j < arr.length; j++) {
        if (arr[j] < arr[min]) {
          min = j;
        }
      }
      int temp = arr[i];
      arr[i] = arr[min];
      arr[min] = temp;
    }
  }
}

void task2() {
  print('\n--- Zavdannia 2 ---');

  List<int> a = [5, 2, 9, 1, 7];
  print('Masyv: $a');
  sortArray(a);
  print('Bulbashkoiu: $a');

  List<int> b = [8, 3, 6, 4, 0];
  print('Masyv: $b');
  sortArray(b, method: 'selection');
  print('Vyborom: $b');
}
