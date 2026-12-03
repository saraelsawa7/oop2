import 'dart:math';

class GeometricObject {
  String color;
  bool filled;

  GeometricObject({this.color = 'white', this.filled = false});

  @override
  String toString() {
    return 'GeometricObject: color = $color, filled = $filled';
  }
}

class Triangle extends GeometricObject {
  double side1;
  double side2;
  double side3;

  Triangle({
    this.side1 = 1.0,
    this.side2 = 1.0,
    this.side3 = 1.0,
    super.color,
    super.filled,
  });

  double getPerimeter() {
    return side1 + side2 + side3;
  }

  double getArea() {
    double s = getPerimeter() / 2;
    double value = s * (s - side1) * (s - side2) * (s - side3);
    return value > 0 ? sqrt(value) : 0.0;
  }

  @override
  String toString() {
    return 'Triangle: side1 = $side1, side2 = $side2, side3 = $side3';
  }
}

class Rectangle extends GeometricObject {
  double height;
  double width;

  Rectangle({
    this.height = 1.0,
    this.width = 1.0,
    super.color,
    super.filled,
  });

  double getArea() {
    return width * height;
  }

  double getPerimeter() {
    return 2 * (width + height);
  }

  @override
  String toString() {
    return 'Rectangle: height = $height, width = $width';
  }
}

void main() {
  var t1 = Triangle();
  var t2 = Triangle(side1: 3, side2: 4, side3: 5, color: 'red', filled: true);
  print(t2);
  print('Area: ${t2.getArea()}, Perimeter: ${t2.getPerimeter()}');
  print(t2.color);

  var r1 = Rectangle(height: 5, width: 4, color: 'blue', filled: true);
  print(r1);
  print('Area: ${r1.getArea()}, Perimeter: ${r1.getPerimeter()}');
  print(t1);
  print(r1.color);

}