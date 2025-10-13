import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

/// 异步函数：从网络获取JSON数据
Future<Map<String, dynamic>> fetchJsonData(String url) async {
  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    // 解析响应体为JSON
    return jsonDecode(response.body) as Map<String, dynamic>;
  } else {
    // 如果请求失败，抛出异常
    throw Exception('Failed to load data: ${response.statusCode}');
  }
}

/// 将数据写入一个随机命名的.dart文件
Future<String> writeDataToFile(dynamic data) async {
  // 生成一个简单的随机文件名
  final randomNum = DateTime.now().millisecondsSinceEpoch;
  final fileName = 'random_data_$randomNum.dart';
  final filePath = '/workspace/dart_async_project/output/$fileName';

  // 确保输出目录存在
  await Directory('/workspace/dart_async_project/output').create(recursive: true);

  // 将数据转换为字符串并写入文件
  final file = File(filePath);
  await file.writeAsString('''
// Auto-generated file: $fileName
// This file contains data fetched from the network.
const networkData = r\'\'\'
${jsonEncode(data)}
\'\'\';
''');

  return filePath;
}

void main() async {
  const apiUrl = 'https://jsonplaceholder.typicode.com/todos/1';

  try {
    print('Fetching data from $apiUrl...');
    final data = await fetchJsonData(apiUrl);
    print('Data fetched successfully: $data');

    print('Writing data to a random file...');
    final filePath = await writeDataToFile(data);
    print('Data written to $filePath');
  } catch (e) {
    print('An error occurred: $e');
  }
}