
import 'command.dart';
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
  final todo = repo.add(title);
  return '[${todo.id}] ${todo.title} — 추가되었습니다.';
}

String _handleList(TodoRepository repo) {
  final todos = repo.getSorted();
  if (todos.isEmpty) return '할 일이 없습니다.';
  return todos.map((t) => t.toString()).join('\n');
}

String _handleDone(int id, TodoRepository repo) {
  if (id <= 0) return '올바른 ID를 입력하세요.';
  final success = repo.toggleDone(id);
  if (!success) return '[$id] — 해당 할 일을 찾을 수 없습니다.';
  final todo = repo.getById(id)!;
  final state = todo.isDone ? '완료 처리' : '미완료로 복원';
  return '[${todo.id}] ${todo.title} — $state했습니다.';
}

String _handleDelete(int id, TodoRepository repo) {
  if (id <= 0) return '올바른 ID를 입력하세요.';
  final todo = repo.getById(id);
  if (todo == null) return '[$id] — 해당 할 일을 찾을 수 없습니다.';
  repo.delete(id);
  return '[${todo.id}] ${todo.title} — 삭제했습니다.';
}
