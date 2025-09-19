Future<String> generateReport() {
  return Future.delayed(Duration(seconds: 1), () => 'Report generated!');
}

Future<String> generateReportAsync() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Report generated!';
}

Future<int> fetchUserId() async {
  await Future.delayed(Duration(seconds: 1));
  return 123;
}

Future<String> fetchUserDetails(int userId) async {
  await Future.delayed(Duration(seconds: 1));
  return 'User #$userId - Alice';
}

Future<String> fetchConfiguration() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Configuration loaded';
}

Future<String> loadResources() async {
  await Future.delayed(Duration(seconds: 2));
  return 'Resources loaded';
}

void main() async {
  generateReport().then((result) => print(result));

  var report = await generateReportAsync();
  print(report);

  var userId = await fetchUserId();
  var userDetails = await fetchUserDetails(userId);
  print(userDetails);

  var results = await Future.wait([fetchConfiguration(), loadResources()]);
  print(results[0]);
  print(results[1]);
  print('System Ready');
}
