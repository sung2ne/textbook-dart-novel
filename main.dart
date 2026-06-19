class Vector {
  final double x;
  final double y;
  final double z;

  const Vector(this.x, this.y, this.z);

  // 2D 벡터를 만들 때 z는 0으로 고정
  const Vector.xy(double x, double y) : this(x, y, 0);

  // 원점 벡터
  const Vector.zero() : this(0, 0, 0);

  // 단위 벡터
  const Vector.unitX() : this(1, 0, 0);
  const Vector.unitY() : this(0, 1, 0);
  const Vector.unitZ() : this(0, 0, 1);

  @override
  String toString() => 'Vector($x, $y, $z)';
}

void main() {
  var v1 = Vector(1, 2, 3);
  var v2 = Vector.xy(3, 4);
  var v3 = Vector.zero();
  var ux = Vector.unitX();

  print(v1); // Vector(1.0, 2.0, 3.0)
  print(v2); // Vector(3.0, 4.0, 0.0)
  print(v3); // Vector(0.0, 0.0, 0.0)
  print(ux); // Vector(1.0, 0.0, 0.0)
}
