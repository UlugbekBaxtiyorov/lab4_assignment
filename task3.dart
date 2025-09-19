class Animal {
  void makeSound() {
    print('Animal sound');
  }
}

class Dog extends Animal {
  @override
  void makeSound() {
    print('Woof!');
  }
}

class Cat extends Animal {
  @override
  void makeSound() {
    print('Meow!');
  }
}

class Shape {
  String color;
  Shape(this.color);
}

class Circle extends Shape {
  double radius;
  Circle(String color, this.radius) : super(color);
}

class Square extends Shape {
  double sideLength;
  Square(String color, this.sideLength) : super(color);
}

class Employee {
  String name;
  double baseSalary;
  Employee(this.name, this.baseSalary);

  double calculateSalary() {
    return baseSalary;
  }
}

class Manager extends Employee {
  double bonus;
  Manager(String name, double baseSalary, this.bonus) : super(name, baseSalary);

  @override
  double calculateSalary() {
    return baseSalary + bonus;
  }
}

class LibraryItem {
  String title;
  int id;
  LibraryItem(this.title, this.id);

  String getDetails() {
    return 'Title: $title, ID: $id';
  }
}

class Book extends LibraryItem {
  String author;
  Book(String title, int id, this.author) : super(title, id);

  @override
  String getDetails() {
    return 'Book - Title: $title, ID: $id, Author: $author';
  }
}

class DVD extends LibraryItem {
  String director;
  DVD(String title, int id, this.director) : super(title, id);

  @override
  String getDetails() {
    return 'DVD - Title: $title, ID: $id, Director: $director';
  }
}

void main() {
  var dog = Dog();
  var cat = Cat();
  dog.makeSound();
  cat.makeSound();

  var circle = Circle('Red', 5.0);
  var square = Square('Blue', 4.0);
  print('Circle color: ${circle.color}, radius: ${circle.radius}');
  print('Square color: ${square.color}, side: ${square.sideLength}');

  var employee = Employee('Alice', 3000);
  var manager = Manager('Bob', 4000, 1000);
  print('${employee.name} salary: ${employee.calculateSalary()}');
  print('${manager.name} salary: ${manager.calculateSalary()}');

  var book = Book('1984', 1, 'George Orwell');
  var dvd = DVD('Inception', 2, 'Christopher Nolan');
  print(book.getDetails());
  print(dvd.getDetails());
}
