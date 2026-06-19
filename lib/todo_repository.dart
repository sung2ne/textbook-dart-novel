
import 'todo.dart';

class TodoRepository {
  final List<Todo> _todos = [];
  int _nextId = 1;

  List<Todo> getAll() => List.unmodifiable(_todos);

  Todo? getById(int id) {
    try {
      return _todos.firstWhere((t) => t.id == id);
    } on StateError {
      return null;
    }
  }

  Todo add(String title) {
    final todo = Todo(
      id: _nextId++,
      title: title,
      createdAt: DateTime.now(),
    );
    _todos.add(todo);
    return todo;
  }

  bool toggleDone(int id) {
    final todo = getById(id);
    if (todo == null) return false;
    todo.isDone = !todo.isDone;
    return true;
  }

  bool delete(int id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index == -1) return false;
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
