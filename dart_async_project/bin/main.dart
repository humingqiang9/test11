import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

/// Fetches data from a public API and saves it to a randomly named .dart file.
Future<void> fetchAndSaveData() async {
  const String apiUrl = 'https://jsonplaceholder.typicode.com/posts/1';

  try {
    print('Fetching data from $apiUrl...');
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);

      // Generate a random filename
      final String randomFileName = 'data_${DateTime.now().millisecondsSinceEpoch}.dart';

      print('Data fetched successfully. Saving to $randomFileName...');

      // Create the content for the new file
      final String fileContent = '''
// This file was generated at ${DateTime.now().toIso8601String()}.
// It contains data fetched from $apiUrl.

const Map<String, dynamic> fetchedData = $data;

void main() {
  print('Fetched Title: \${fetchedData['title']}');
  print('Fetched Body: \${fetchedData['body']}');
}
''';

      // Write the content to the new file
      final file = File(randomFileName);
      await file.writeAsString(fileContent);

      print('Data successfully saved to ${file.absolute.path}');
    } else {
      print('Failed to load data. Status code: ${response.statusCode}');
    }
  } catch (e) {
    print('An error occurred: $e');
  }
}

void main() async {
  await fetchAndSaveData();
}