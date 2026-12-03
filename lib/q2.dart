class Person {
  String name;
  String address;

  Person(this.name, this.address);

  @override
  String toString() {
    return '$name($address)';
  }
}

class Student extends Person {
  int numCourses = 0;
  List<String> courses = [];
  List<int> grades = [];

  Student(super.name, super.address);

  void addCourseGrade(String course, int grade) {
    courses.add(course);
    grades.add(grade);
    numCourses = courses.length;
  }

  void printGrades() {
    for (int i = 0; i < courses.length; i++) {
      String gradeValue = i < grades.length ? grades[i].toString() : 'N/A';
      print('${courses[i]}: $gradeValue');
    }
  }

  double getAverageGrades() {
    if (grades.isEmpty) return 0.0;
    int sum = grades.reduce((a, b) => a + b);
    return sum / grades.length;
  }

  @override
  String toString() {
    return 'Student: $name($address)';
  }
}

class Teacher extends Person {
  int numCourses = 0;
  List<String> courses = [];

  Teacher(super.name, super.address);

  bool addCourse(String course) {
    if (courses.contains(course)) {
      return false;
    }
    courses.add(course);
    numCourses = courses.length;
    return true;
  }

  bool removeCourse(String course) {
    if (!courses.contains(course)) {
      return false;
    }
    courses.remove(course);
    numCourses = courses.length;
    return true;
  }

  @override
  String toString() {
    return 'Teacher: $name($address)';
  }
}

void main() {
  var student = Student('Sara', 'zagazig');
  student.addCourseGrade('database', 95);
  student.addCourseGrade('algorithms', 90);
  print(student);
  student.printGrades();
  print('Average: ${student.getAverageGrades()}');

  var teacher = Teacher('Eng. Ahmed', 'cairo');
  print(teacher.addCourse('Dart'));
  print(teacher.addCourse('Dart'));
  print(teacher.removeCourse('Dart'));
  print(teacher.removeCourse('Dart'));
  print(teacher);
}