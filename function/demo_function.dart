import 'dart:math';

void main() {
  // ================= Basic Function =================
  greet(); // calling function

  // ================= Function with Return Type =================
  int sum = add(5, 10);
  print("Sum = $sum");

  // ================= Function with Parameters =================
  print("Multiply = ${multiply(4, 3)}");

  // Named & Optional Parameters
  printUserInfo("Alice", age: 25);
  printUserInfo("Bob");

  // Default Parameter
  printArea(5, 3);
  printArea(5, 3, unit: "cm");

  // ================= Anonymous Function =================
  var numbers = [1, 2, 3, 4];
  numbers.forEach((n) {
    print("Anonymous Function -> Number: $n");
  });

  // ================= Arrow Function =================
  numbers.forEach((n) => print("Arrow Function -> Square: ${n * n}"));

  // ================= Scope =================
  print("\n--- Scope Example ---");
  int outer = 100;
  void innerFunction() {
    int inner = 200;
    print("Outer = $outer, Inner = $inner"); // outer accessible here
  }
  innerFunction();
  // print(inner); //  Error: inner not accessible here

  // ================= Math Library =================
  print("\n--- Math Examples ---");
  print("PI = ${pi}");
  print("Square root of 16 = ${sqrt(16)}");
  print("Power 2^3 = ${pow(2, 3)}");
  print("Max of (5, 9) = ${max(5, 9)}");
  print("Min of (5, 9) = ${min(5, 9)}");
  print("Random number (0-9): ${Random().nextInt(10)}");
}

// ================= Function Definitions =================

// 1. Function without return type
void greet() {
  print("Hello from Dart function!");
}

// 2. Function with return type
int add(int a, int b) {
  return a + b;
}

// 3. Function with parameters
int multiply(int a, int b) => a * b;

// 4. Named & Optional Parameters
void printUserInfo(String name, {int age = 0}) {
  print("Name: $name, Age: $age");
}

// 5. Function with default parameter
void printArea(int length, int width, {String unit = "m"}) {
  int area = length * width;
  print("Area = $area $unit²");
}
