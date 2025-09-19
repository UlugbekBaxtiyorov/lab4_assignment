enum OrderStatus { pending, processing, shipped, delivered, cancelled }

enum TrafficLight { red, yellow, green }

String trafficAction(TrafficLight light) {
  switch (light) {
    case TrafficLight.red:
      return 'Stop';
    case TrafficLight.yellow:
      return 'Caution';
    case TrafficLight.green:
      return 'Go';
  }
}

enum UserRole { admin, editor, guest }

class User {
  String name;
  UserRole role;

  User(this.name, this.role);

  bool hasEditPermission() {
    return role == UserRole.admin || role == UserRole.editor;
  }
}

enum TrafficLightWithDuration {
  red(30),
  yellow(5),
  green(45);

  final int durationInSeconds;
  const TrafficLightWithDuration(this.durationInSeconds);
}

void main() {
  var status = OrderStatus.shipped;
  print('Order status: $status');

  print('Red light action: ${trafficAction(TrafficLight.red)}');
  print('Yellow light action: ${trafficAction(TrafficLight.yellow)}');
  print('Green light action: ${trafficAction(TrafficLight.green)}');

  var user1 = User('Alice', UserRole.admin);
  var user2 = User('Bob', UserRole.guest);
  print('${user1.name} can edit: ${user1.hasEditPermission()}');
  print('${user2.name} can edit: ${user2.hasEditPermission()}');

  for (var light in TrafficLightWithDuration.values) {
    print('${light.name} lasts ${light.durationInSeconds} seconds');
  }
}
