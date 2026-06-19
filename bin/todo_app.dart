
import 'dart:io';

import 'package:todo_app/command.dart';
import 'package:todo_app/todo_handler.dart';
import 'package:todo_app/todo_repository.dart';
import 'package:todo_app/todo_service.dart';

Future<void> main() async {
  final service = TodoService();
  final repo = TodoRepository();

  // 파일에서 데이터 불러오기
  final savedTodos = await service.load();
  repo.loadAll(savedTodos);

  print('할 일 관리 앱에 오신 것을 환영합니다.');
  print('명령어: add <내용> | list | done <id> | delete <id> | exit');
  print('');

  // 사용자 입력 루프
  while (true) {
    stdout.write('> ');
    final input = stdin.readLineSync() ?? '';

    final command = parseCommand(input);
    if (command == null) {
      print('알 수 없는 명령어입니다. (add, list, done, delete, exit)');
      continue;
    }

    if (command is ExitCommand) {
      await service.save(repo.getAll().toList());
      print('저장 후 종료합니다.');
      break;
    }

    final result = handleCommand(command, repo);
    if (result.isNotEmpty) print(result);
  }
}
