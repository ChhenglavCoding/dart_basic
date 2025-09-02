// ==========================================
//  OOP in Dart - Full Guide with Examples
// ==========================================



// ------------------------------------------
// 1. Class in Dart
// ------------------------------------------
class Person {
  String name = "";
  int age = 0;

  void introduce() {
    print("Hi, I’m $name and I’m $age years old.");
  }
}
/*
 Explanation:
- A class is a blueprint for creating objects.
- It contains fields (variables) and methods (functions).
*/


// ------------------------------------------
// 2. Object in Dart
// ------------------------------------------
void demoObject() {
  var person = Person();
  person.name = "John";
  person.age = 25;
  person.introduce();
}
/*
 Explanation:
- An object is an instance of a class.
*/


// ------------------------------------------
// 3. Constructor in Dart
// ------------------------------------------
class Car {
  String brand;
  Car(this.brand); // Constructor
}
/*
 Explanation:
- A constructor initializes an object when created.
*/


// ------------------------------------------
// 4. Default Constructor in Dart
// ------------------------------------------
class Animal {
  String type = "Dog";
}
/*
Explanation:
- If no constructor is defined, Dart provides a default one.
*/


// ------------------------------------------
// 5. Parameterized Constructor in Dart
// ------------------------------------------
class Student {
  String name;
  int age;
  Student(this.name, this.age);
}
/*
 Explanation:
- Allows passing values at object creation.
*/


// ------------------------------------------
// 6. Named Constructor in Dart
// ------------------------------------------
class Point {
  int x, y;
  Point.origin() : x = 0, y = 0;
  Point.custom(this.x, this.y);
}
/*
 Explanation:
- Named constructors allow multiple ways to initialize objects.
*/


// ------------------------------------------
// 7. Constant Constructor in Dart
// ------------------------------------------
class Color {
  final int red, green, blue;
  const Color(this.red, this.green, this.blue);
}
/*
 Explanation:
- Creates immutable objects with const keyword.
*/


// ------------------------------------------
// 8. Encapsulation in Dart
// ------------------------------------------
class BankAccount {
  double _balance = 0; // private variable

  void deposit(double amount) {
    _balance += amount;
  }

  double get balance => _balance;
}
/*
 Explanation:
- Encapsulation hides internal details (using `_`).
- Provides controlled access via getters/setters.
*/


// ------------------------------------------
// 9. Getter and Setter in Dart
// ------------------------------------------
class Temperature {
  double _celsius = 0;

  set celsius(double value) {
    if (value >= -273.15) _celsius = value;
  }

  double get celsius => _celsius;
}
/*
 Explanation:
- Getters provide read access.
- Setters provide controlled write access.
*/


// ------------------------------------------
// 10. Inheritance in Dart
// ------------------------------------------
class AnimalSound {
  void sound() => print("Some sound");
}

class Dog extends AnimalSound {
  @override
  void sound() => print("Bark");
}
/*
 Explanation:
- A class can extend another using `extends`.
- The child can override methods.
*/


// ------------------------------------------
// 11. Inheritance of Constructor & Super
// ------------------------------------------
class Human {
  String name;
  Human(this.name);
}

class Employee extends Human {
  Employee(String name) : super(name);

  void introduce() {
    super.name; // accessing parent variable
    print("Employee: $name");
  }
}
/*
 Explanation:
- Child can call parent constructor using `super`.
- `super` also allows calling parent methods/variables.
*/


// ------------------------------------------
// 12. Polymorphism in Dart
// ------------------------------------------
class Shape {
  void draw() => print("Drawing shape");
}

class Circle extends Shape {
  @override
  void draw() => print("Drawing circle");
}
/*
 Explanation:
- Same method name, different behavior (override).
*/


// ------------------------------------------
// 13. Static in Dart
// ------------------------------------------
class MathUtils {
  static double pi = 3.14;
  static double square(double n) => n * n;
}
/*
 Explanation:
- Static members belong to the class, not to objects.
*/


// ------------------------------------------
// 14. Enum in Dart
// ------------------------------------------
enum Days { Monday, Tuesday, Wednesday }
/*
 Explanation:
- Enum defines a set of constant values.
*/


// ------------------------------------------
// 15. Abstract Class in Dart
// ------------------------------------------
abstract class Vehicle {
  void move(); // abstract method
}

class Bus extends Vehicle {
  @override
  void move() => print("Bus is moving");
}
/*
 Explanation:
- Abstract class cannot be instantiated.
- Must be extended or implemented.
*/


// ------------------------------------------
// 16. Interface in Dart
// ------------------------------------------
class Printer {
  void printData() {}
}

class Scanner {
  void scan() {}
}

class AllInOne implements Printer, Scanner {
  @override
  void printData() => print("Printing...");
  @override
  void scan() => print("Scanning...");
}
/*
 Explanation:
- Dart does not have `interface` keyword.
- Any class can be used as an interface with `implements`.
*/


// ------------------------------------------
// 17. Mixin in Dart
// ------------------------------------------
mixin Logger {
  void log(String msg) => print("Log: $msg");
}

class Service with Logger {
  void start() {
    log("Service started");
  }
}
/*
 Explanation:
- Mixin allows code reuse without inheritance.
*/


// ------------------------------------------
// 18. Factory Constructor in Dart
// ------------------------------------------
class Database {
  static final Database _instance = Database._internal();
  factory Database() => _instance;
  Database._internal();
}
/*
 Explanation:
- Factory constructor returns existing object (singleton).
*/


// ------------------------------------------
// 19. Generic in Dart
// ------------------------------------------
class Box<T> {
  T value;
  Box(this.value);
}

void demoGeneric() {
  var intBox = Box<int>(10);
  var strBox = Box<String>("Hello");
  print("Int: ${intBox.value}, String: ${strBox.value}");
}
/*
 Explanation:
- Generics let you create classes/methods for any type.
*/


// ==========================================
// MAIN FUNCTION
// ==========================================
void main() {
  // Demo object
  demoObject();

  // Constructor
  var car = Car("Toyota");
  print("Car brand: ${car.brand}");

  // Named constructor
  var p1 = Point.origin();
  var p2 = Point.custom(5, 10);
  print("Point1: (${p1.x}, ${p1.y}), Point2: (${p2.x}, ${p2.y})");

  // Constant constructor
  const red = Color(255, 0, 0);
  print("Color red: (${red.red}, ${red.green}, ${red.blue})");

  // Encapsulation
  var acc = BankAccount();
  acc.deposit(100);
  print("Balance: ${acc.balance}");

  // Getter and Setter
  var temp = Temperature();
  temp.celsius = 36.5;
  print("Temperature: ${temp.celsius} °C");

  // Inheritance
  var dog = Dog();
  dog.sound();

  // Super
  var emp = Employee("Alice");
  emp.introduce();

  // Polymorphism
  Shape s = Circle();
  s.draw();

  // Static
  print("Pi: ${MathUtils.pi}");
  print("Square of 4: ${MathUtils.square(4)}");

  // Enum
  var today = Days.Monday;
  print("Today is $today");

  // Abstract class
  Vehicle bus = Bus();
  bus.move();

  // Interface
  var device = AllInOne();
  device.printData();
  device.scan();

  // Mixin
  var service = Service();
  service.start();

  // Factory constructor
  var db1 = Database();
  var db2 = Database();
  print("DB instances are same: ${db1 == db2}");

  // Generics
  demoGeneric();
}
