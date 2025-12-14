class Student {
  String name;
  int roll;

  Student(this.name, this.roll);

  void displayInfo() {
    print("Name: $name");
    print("Roll: $roll");
  }
}

class Person {
  String name;
  Person(this.name);
}

class Teacher extends Person {
  String subject;
  Teacher(super.name, this.subject);

  void displayTeacherInfo() {
    print("Name: $name");
    print("Subject: $subject");
  }
}

abstract class Shape {
  double _area = 0.0;

  double area();

  void setArea(double value) {
    _area = value;
  }

  double get getArea => _area;
}

class Circle extends Shape {
  double radius;

  Circle(this.radius);

  @override
  double area() {
    double calculatedArea = 3.1416 * radius * radius;
    setArea(calculatedArea);
    return calculatedArea;
  }
  void displayCircleInfo(){
    print('Radius: $radius');
    print('Area: ${getArea.toStringAsFixed(2)}');
  }
}

void main() {
  print("--Problem 1--");
  Student s1 = Student("Nusrat", 101);
  s1.displayInfo();

  print("\n--Problem 2--");
  Teacher t1 = Teacher("Nishat", "Math");
  t1.displayTeacherInfo();

  print("\n--Problem 3--");
  Circle c1 = Circle(5);
  c1.area();
  c1.displayCircleInfo();
}
