enum Direction { north, south, east, west }

void main() {
  // 이름으로 찾기
  var dir = Direction.values.byName('north');
  print(dir); // Direction.north

  // 인덱스로 찾기
  var second = Direction.values[1];
  print(second); // Direction.south

  // 비교
  print(Direction.north == Direction.north); // true
  print(Direction.north.index < Direction.east.index); // true

  // Set으로 사용
  var allowed = {Direction.north, Direction.east};
  print(allowed.contains(Direction.south)); // false
}
