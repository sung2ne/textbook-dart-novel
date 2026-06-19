
import 'exceptions.dart';
import 'todo.dart';

class TodoRepository {
  final List<Todo> _todos = [];
  int _nextId = 1;

  List<Todo> getAll() => List.unmodifiable(_todos);

  Todo getById(int id) {
    try {
      return _todos.firstWhere((t) => t.id == id);
    } on StateError {
      throw TodoNotFoundException(id);
    }
  }

  Todo add(String title) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) {
      throw InvalidInputException('할 일 내용을 입력하세요.');
    }
    final todo = Todo(
      id: _nextId++,
      title: trimmed,
      createdAt: DateTime.now(),
    );
    _todos.add(todo);
    return todo;
  }

  bool toggleDone(int id) {
    if (id <= 0) throw InvalidInputException('ID는 1 이상이어야 합니다.');
    final todo = getById(id);   // TodoNotFoundException 던질 수 있음
    todo.isDone = !todo.isDone;
    return true;
  }

  bool delete(int id) {
    if (id <= 0) throw InvalidInputException('ID는 1 이상이어야 합니다.');
    getById(id);   // 존재 확인 — 없으면 TodoNotFoundException
    final index = _todos.indexWhere((t) => t.id == id);
    _todos.removeAt(index);
    return true;
  }

  void loadAll(List<Todo> todos) {
    _todos.clear();
    _todos.addAll(todos);
    if (_todos.isNotEmpty) {
      _nextId = _todos.map((t) => t.id).reduce((a, b) => a > b ? a : b) + 1;
    }
  }

  List<Todo> getPending() =>
      _todos.where((t) => !t.isDone).toList();

  List<Todo> getDone() =>
      _todos.where((t) => t.isDone).toList();

  List<Todo> getSorted() {
    final sorted = [..._todos];
    sorted.sort((a, b) => a.id.compareTo(b.id));
    return sorted;
  }

  int get totalCount => _todos.length;
  int get doneCount => _todos.where((t) => t.isDone).length;
}
