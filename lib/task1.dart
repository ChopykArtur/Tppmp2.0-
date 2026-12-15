
class Person {
  String name;
  Son? child;

  Person(this.name) {
    print('Створено Person: $name');
  }

  void dispose() {
    print('Звільнено Person: $name');
  }
}

class Son {
  String name;
  Person? parent;
  WeakReference<Person>? weakParent;

  Son(this.name) {
    print('Створено Son: $name');
  }

  void dispose() {
    print('Звільнено Son: $name');
  }
}

void task1() {
  print('\nЗавдання 1');

  // Створення об'єкта
  Person person = Person('Іван');

  // Об'єкт у блоці
  {
    Person p = Person('Петро');
    print('Ім\'я: ${p.name}');
  }

  // Створення об'єкта Son
  Son son = Son('Андрій');

  // Циклічні посилання
  person.child = son;
  son.parent = person;

  print('Створено циклічні посилання');

  // Використання слабкого посилання
  son.parent = null;
  son.weakParent = WeakReference(person);

  print('Циклічне посилання розірвано');

  // Звільнення зв'язків
  person.child = null;

  son.dispose();
  person.dispose();
}
