
import 'package:todo_app/command.dart';
import 'package:todo_app/todo_repository.dart';
import 'package:todo_app/todo_handler.dart';

void main() {
  final repo = TodoRepository();

  final commands = [
    parseCommand('add Dart 교재 읽기')!,
    parseCommand('add 운동하기')!,
    parseCommand('list')!,
    parseCommand('done 1')!,
    parseCommand('list')!,
    parseCommand('delete 2')!,
    parseCommand('list')!,
  ];

  for (final cmd in commands) {
    final result = handleCommand(cmd, repo);
    print(result);
  }
}
