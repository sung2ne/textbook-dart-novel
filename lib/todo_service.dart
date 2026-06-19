
import 'dart:convert';
import 'dart:io';

import 'todo.dart';

class TodoService {
  final String filePath;

  TodoService({this.filePath = 'todos.json'});

  Future<List<Todo>> load() async {
    final file = File(filePath);
    if (!await file.exists()) {
      return [];
    }

    try {
      final content = await file.readAsString();
      if (content.trim().isEmpty) return [];

      final List<dynamic> jsonList = jsonDecode(content) as List<dynamic>;
      return jsonList
          .map((e) => Todo.fromJson(e as Map<String, dynamic>))
          .toList();
    } on FormatException catch (e) {
      print('⚠ 저장 파일이 손상되었습니다. 빈 목록으로 시작합니다. ($e)');
      return [];
    } on IOException catch (e) {
      print('⚠ 파일 읽기 오류: $e');
      return [];
    }
  }

  Future<void> save(List<Todo> todos) async {
    try {
      final file = File(filePath);
      final jsonList = todos.map((t) => t.toJson()).toList();
      final content = jsonEncode(jsonList);
      await file.writeAsString(content);
    } on IOException catch (e) {
      print('⚠ 파일 저장 오류: $e');
    }
  }
}
