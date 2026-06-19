
class TodoNotFoundException implements Exception {
  final int id;
  TodoNotFoundException(this.id);

  @override
  String toString() => '[$id] 번 할 일을 찾을 수 없습니다.';
}

class InvalidInputException implements Exception {
  final String message;
  InvalidInputException(this.message);

  @override
  String toString() => '입력 오류: $message';
}
