abstract class Vehicle {
  String brand;
  Vehicle(this.brand);
  void move();
  void stop();
}

abstract class Electric {
  int batteryLevel;
  Electric(this.batteryLevel);
  void charge();
  int get range;
}

class ElectricCar extends Vehicle implements Electric {
  @override
  int batteryLevel;

  ElectricCar(String brand, this.batteryLevel) : super(brand);

  @override
  void move() => print('$brand 전기차가 조용히 달립니다.');

  @override
  void stop() => print('$brand 전기차가 멈춥니다. 회생제동 작동.');

  @override
  void charge() => print('$brand 충전 중... 현재 $batteryLevel%');

  @override
  int get range => batteryLevel * 5; // 1%당 5km 가정
}

void main() {
  var car = ElectricCar('Ioniq 6', 80);
  car.move();
  car.stop();
  car.charge();
  print('주행 가능 거리: ${car.range}km');
}
