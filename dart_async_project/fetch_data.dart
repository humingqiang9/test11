// This file simulates the asynchronous data fetching function.
// Since the Dart SDK is not available in this environment, 
// we cannot run `dart pub get` or execute the code.
// The code is written for demonstration purposes.

import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// Simulates fetching data from an API asynchronously.
Future<String> fetchDataFromApi() async {
  // In a real scenario, you would use an HTTP client like `http` package.
  // For simulation, we return mock data after a delay.
  await Future.delayed(Duration(seconds: 1));
  return jsonEncode({
    'userId': 1,
    'id': 1,
    'title': 'delectus aut autem',
    'completed': false,
  });
}

/// Saves the provided data string to a randomly named .dart file.
void saveDataToFile(String data) {
  var random = Random();
  String randomFileName = 'random_data_${random.nextInt(10000)}.dart';
  File file = File(randomFileName);
  file.writeAsStringSync(data);
  print('Data saved to \$randomFileName');
}

void main() async {
  print('Fetching data...');
  String data = await fetchDataFromApi();
  print('Data received: \$data');
  saveDataToFile(data);
  print('Process completed.');
}