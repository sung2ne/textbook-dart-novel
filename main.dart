class LivingThing {
  bool alive = true;
  void grow() => print('성장합니다.');
}

class Animal extends LivingThing {
  String name;
  Animal(this.name);
  void breathe() => print('$name이(가) 호흡합니다.');
}

class Mammal extends Animal {
  Mammal(String name) : super(name);
  void nurture() => print('$name이(가) 새끼를 돌봅니다.');
}

class Human extends Mammal {
  String language;
  Human(String name, this.language) : super(name);
  void speak() => print('$name이(가) $language로 말합니다.');
}

void main() {
  var human = Human('홍길동', '한국어');
  human.grow();     // LivingThing에서
  human.breathe();  // Animal에서
  human.nurture();  // Mammal에서
  human.speak();    // Human에서
  print(human.alive); // LivingThing에서
}
