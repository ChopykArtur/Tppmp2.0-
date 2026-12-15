
class Operand {
  int number;
  Operand? operand;
  void Function()? aBlock;

  Operand(this.number) {
    print('Створено Operand: $number');
  }

  // Звичайне замикання
  void strongBlock() {
    aBlock = () {
      print('Число: $number');
    };
  }

  // Слабке посилання
  void weakBlock() {
    var weakSelf = WeakReference(this);

    aBlock = () {
      var obj = weakSelf.target;

      if (obj != null) {
        print('Число: ${obj.number}');
      }
    };
  }
}

void task2() {
  print('\nЗавдання 2');

  // Частина 1
  Operand a = Operand(10);
  Operand b = Operand(20);

  a.operand = b;
  b.operand = a;

  // Замикання для суми
  a.aBlock = () {
    print('Сума: ${a.number + b.number}');
  };

  a.aBlock!();

  print('Створено циклічні посилання');

  // Замикання зі слабким посиланням
  var weakA = WeakReference(a);

  a.aBlock = () {
    var obj = weakA.target;

    if (obj != null && obj.operand != null) {
      print('Сума: ${obj.number + obj.operand!.number}');
    }
  };

  a.aBlock!();

  a.operand = null;
  b.operand = null;
  a.aBlock = null;

  print('Посилання розірвано');

  // Частина 2
  Operand? x = Operand(5);
  x.strongBlock();
  x.aBlock!();
  x = null;

  print('Об\'єкт x більше не використовується');

  Operand? y = Operand(8);
  y.weakBlock();
  y.aBlock!();
  y = null;

  print('Використано слабке посилання');
}
