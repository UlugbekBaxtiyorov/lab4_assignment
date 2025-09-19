void printElementAt(List list, int index) {
  try {
    print('Element at $index: ${list[index]}');
  } on RangeError {
    print('Error: Invalid index.');
  }
}

void parseAge(String input) {
  try {
    var age = int.parse(input);
    print('Your age is $age');
  } on FormatException {
    print('Error: Invalid number format.');
  }
}

class InvalidInputException implements Exception {
  final String message;
  InvalidInputException(this.message);
  @override
  String toString() => 'InvalidInputException: $message';
}

void processText(String text) {
  if (text.isEmpty) {
    throw InvalidInputException('Input cannot be empty.');
  }
  print('Processing: $text');
}

void readDatabase() {
  try {
    print('Reading data from database...');
    throw Exception('Database read error');
  } catch (e) {
    print('Error: $e');
  } finally {
    print('Database connection closed.');
  }
}

void main() {
  printElementAt([1, 2, 3], 1);
  printElementAt([1, 2, 3], 5);

  parseAge('25');
  parseAge('abc');

  try {
    processText('');
  } on InvalidInputException catch (e) {
    print(e);
  }

  readDatabase();
}
