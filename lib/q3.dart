abstract class Shape {
  String color;

  Shape({this.color = 'white'});

  double getArea();

  @override
  String toString();
}

class Rectangle extends Shape {
  int length;
  int width;

  Rectangle({required this.length, required this.width, super.color = 'white'});

  @override
  double getArea() {
    return (length * width).toDouble();
  }

  @override
  String toString() {
    return 'Rectangle (color: $color, length: $length, width: $width)';
  }
}

class Triangle extends Shape {
  int base;
  int height;

  Triangle({required this.base, required this.height, super.color = 'white'});

  @override
  double getArea() {
    return 0.5 * base * height;
  }

  @override
  String toString() {
    return 'Triangle (color: $color, base: $base, height: $height)';
  }
}

void main() {
  List<Shape> shapes = [
    Rectangle(length: 6, width: 4, color: 'green'),
    Triangle(base: 10, height: 5, color: 'yellow'),
  ];

  for (var shape in shapes) {
    print(shape);
    print('Area: ${shape.getArea()}');
  }
}