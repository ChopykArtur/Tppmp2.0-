
class Contact {
  String name;
  Number? number;

  Contact(this.name) {
    print('Створено Contact');
  }
}

class Number {
  String value;
  WeakReference<Contact> contact;

  Number(this.value, Contact person)
      : contact = WeakReference(person) {
    print('Створено Number');
  }
}

void task4() {
  print('\nЗавдання 4');

  // Створення об'єктів
  Contact contact = Contact('Іван');
  Number number = Number('123456789', contact);

  // Зберігаємо номер
  contact.number = number;

  print('Ім\'я: ${contact.name}');
  print('Номер: ${contact.number?.value}');

  // Перевірка посилання
  print('Контакт: ${number.contact.target?.name}');

  // Видалення зв'язку
  contact.number = null;

  print('Посилання на номер видалено');
}
