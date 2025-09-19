class Book {
  String title;
  String author;
  int numberOfPages;

  Book(this.title, this.author, this.numberOfPages);
}

class Student {
  String name;
  int age;
  List<double> grades;

  Student(this.name, this.age, this.grades);

  double calculateAverageGrade() {
    if (grades.isEmpty) return 0.0;
    double sum = grades.reduce((a, b) => a + b);
    return sum / grades.length;
  }
}

class BankAccount {
  int accountNumber;
  String accountHolderName;
  double balance;

  BankAccount(this.accountNumber, this.accountHolderName, this.balance);

  void deposit(double amount) {
    balance += amount;
    print('Deposited \$${amount}, new balance: \$${balance}');
  }

  void withdraw(double amount) {
    if (amount <= balance) {
      balance -= amount;
      print('Withdrew \$${amount}, new balance: \$${balance}');
    } else {
      print('Error: Insufficient funds. Current balance: \$${balance}');
    }
  }
}

class Rectangle {
  double width;
  double height;

  Rectangle(this.width, this.height);

  double get area => width * height;
  double get perimeter => 2 * (width + height);
}

void main() {
  var myBook = Book('The Alchemist', 'Paulo Coelho', 208);
  print('Book: ${myBook.title}, Author: ${myBook.author}, Pages: ${myBook.numberOfPages}');

  var student = Student('Alice', 20, [85.0, 90.5, 78.0]);
  print('${student.name}\'s average grade: ${student.calculateAverageGrade()}');

  var account = BankAccount(12345, 'John Doe', 500.0);
  account.deposit(200);
  account.withdraw(100);
  account.withdraw(700);
  print('Final balance: \$${account.balance}');

  var rectangle = Rectangle(5, 10);
  print('Rectangle Area: ${rectangle.area}');
  print('Rectangle Perimeter: ${rectangle.perimeter}');
}
