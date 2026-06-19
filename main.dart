class Temperature {
  double _celsius;

  Temperature.celsius(this._celsius);

  Temperature.fahrenheit(double fahrenheit)
      : _celsius = (fahrenheit - 32) * 5 / 9;

  Temperature.kelvin(double kelvin)
      : _celsius = kelvin - 273.15;

  double get celsius => _celsius;
  double get fahrenheit => _celsius * 9 / 5 + 32;
  double get kelvin => _celsius + 273.15;

  bool get isBoiling => _celsius >= 100;
  bool get isFreezing => _celsius <= 0;

  @override
  String toString() {
    return '${_celsius.toStringAsFixed(1)}°C';
  }
}

void main() {
  var boiling = Temperature.celsius(100);
  print(boiling);                    // 100.0°C
  print('화씨: ${boiling.fahrenheit}');   // 212.0
  print('끓는점?: ${boiling.isBoiling}'); // true

  var bodyTemp = Temperature.fahrenheit(98.6);
  print('체온: $bodyTemp');           // 37.0°C

  var absolute = Temperature.kelvin(0);
  print('절대영도: $absolute');       // -273.1°C
}
