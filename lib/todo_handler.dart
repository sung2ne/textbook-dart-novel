
import 'command.dart';
import 'exceptions.dart';
import 'todo_repository.dart';

String handleCommand(Command command, TodoRepository repo) {
  return switch (command) {
    AddCommand(title: final t) => _handleAdd(t, repo),
    ListCommand() => _handleList(repo),
    DoneCommand(id: final id) => _handleDone(id, repo),
    DeleteCommand(id: final id) => _handleDelete(id, repo),
    ExitCommand() => '',
  };
}

String _handleAdd(String title, TodoRepository repo) {
  try {
    final todo = repo.add(title);
    return '[${todo.id}] ${todo.title} — 추가되었습니다.';
  } on InvalidInputException catch (e) {
    return e.toString();
  }
}

String _handleList(TodoRepository repo) {
  final todos = repo.getSorted();
  if (todos.isEmpty) return '할 일이 없습니다.';
  return todos.map((t) => t.toString()).join('\n');
}

String _handleDone(int id, TodoRepository repo) {
  try {
    repo.toggleDone(id);
    final todo = repo.getById(id);
    final state = todo.isDone ? '완료 처리' : '미완료로 복원';
    return '[${todo.id}] ${todo.title} — $state했습니다.';
  } on TodoNotFoundException catch (e) {
    return e.toString();
  } on InvalidInputException catch (e) {
    return e.toString();
  }
}

String _handleDelete(int id, TodoRepository repo) {
  try {
    final todo = repo.getById(id);
    final title = todo.title;
    repo.delete(id);
    return '[$id] $title — 삭제했습니다.';
  } on TodoNotFoundException catch (e) {
    return e.toString();
  } on InvalidInputException catch (e) {
    return e.toString();
  }
}
