import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

Future<void> fetchDataAndSave() async {
  try {
    print('Fetching data from JSONPlaceholder...');
    final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print('Data fetched successfully. Saving to file...');

      // Generate a random filename
      final random = DateTime.now().millisecondsSinceEpoch;
      final fileName = '/workspace/dart_async_project/data_$random.dart';

      // Write the data to the file
      final file = File(fileName);
      await file.writeAsString('''
// This file was generated at ${DateTime.now()}.
// It contains data fetched from the network.

final List<Map<String, dynamic>> networkData = [
${data.map((user) => '  ${user.toString()}').join(',\n')}
];
''');

      print('Data successfully saved to $fileName');
    } else {
      print('Failed to fetch data. Status code: ${response.statusCode}');
    }
  } catch (e) {
    print('An error occurred: $e');
  }
}

void main() async {
  await fetchDataAndSave();
}