import 'dart:convert';

class Weapon {
  void action() {
    print('Weapon action');
  }
}

class Sword extends Weapon {
  @override
  void action() {
    print('Swinging!');
  }
}

class Bow extends Weapon {
  @override
  void action() {
    print('Firing!');
  }
}

class Animal {
  void eat() {
    print('Animal eats');
  }
}

class Lion extends Animal {
  @override
  void eat() {
    print('Eating meat.');
  }
}

class Goat extends Animal {
  @override
  void eat() {
    print('Eating grass.');
  }
}

void feed(Animal animal) {
  animal.eat();
}

abstract class PaymentMethod {
  void pay(double amount);
}

class CreditCard extends PaymentMethod {
  @override
  void pay(double amount) {
    print('Paid \$${amount.toStringAsFixed(2)} with Credit Card.');
  }
}

class PayPal extends PaymentMethod {
  @override
  void pay(double amount) {
    print('Paid \$${amount.toStringAsFixed(2)} with PayPal.');
  }
}

void processPayment(PaymentMethod method, double amount) {
  method.pay(amount);
}

abstract class DataFormatter {
  String format(Map<String, dynamic> data);
}

class JSONFormatter extends DataFormatter {
  @override
  String format(Map<String, dynamic> data) {
    return jsonEncode(data);
  }
}

class KeyValueFormatter extends DataFormatter {
  @override
  String format(Map<String, dynamic> data) {
    return data.entries.map((e) => '${e.key}: ${e.value}').join('\n');
  }
}

void main() {
  var weapons = [Sword(), Bow()];
  for (var weapon in weapons) {
    weapon.action();
  }

  var lion = Lion();
  var goat = Goat();
  feed(lion);
  feed(goat);

  var cc = CreditCard();
  var pp = PayPal();
  processPayment(cc, 100.0);
  processPayment(pp, 50.0);

  var data = {'name': 'Alice', 'age': 25};
  var formatters = [JSONFormatter(), KeyValueFormatter()];
  for (var formatter in formatters) {
    print(formatter.format(data));
  }
}
