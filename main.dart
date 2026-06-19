mixin A {
  String greet() => 'A의 인사';
}

mixin B {
  String greet() => 'B의 인사';
}

mixin C {
  String greet() => 'C의 인사';
}

class MyClass with A, B, C {
  // greet()는 마지막 C의 것이 적용됨
}

class AnotherClass with C, B, A {
  // greet()는 마지막 A의 것이 적용됨
}

void main() {
  print(MyClass().greet());      // C의 인사
  print(AnotherClass().greet()); // A의 인사
}
