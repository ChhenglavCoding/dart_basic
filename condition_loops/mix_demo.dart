import 'dart:io';

void main() {
  // ================= Conditions (if/else) =================
  int number = 10;
  if (number > 0) {
    print("Number is positive");
  } else if (number < 0) {
    print("Number is negative");
  } else {
    print("Number is zero");
  }

  // ================= Assert =================
  int age = 20;
  assert(age >= 18, "Age must be 18 or older"); // Will stop program if false
  print("Assert passed, age is $age");

  // ================= Switch Case =================
  String grade = "B";
  switch (grade) {
    case "A":
      print("Excellent");
      break;
    case "B":
      print("Good");
      break;
    case "C":
      print("Fair");
      break;
    default:
      print("Invalid grade");
  }

  // ================= Ternary Operator =================
  int x = 5;
  String result = (x % 2 == 0) ? "Even" : "Odd";
  print("x is $result");

  // ================= Loops =================
  // For Loop
  print("\n--- For Loop ---");
  for (int i = 1; i <= 5; i++) {
    print("i = $i");
  }

  // For Each Loop
  print("\n--- For Each Loop ---");
  List<String> fruits = ["Apple", "Banana", "Mango"];
  for (var fruit in fruits) {
    print(fruit);
  }

  // While Loop
  print("\n--- While Loop ---");
  int count = 1;
  while (count <= 3) {
    print("Count = $count");
    count++;
  }

  // Do While Loop
  print("\n--- Do While Loop ---");
  int j = 1;
  do {
    print("j = $j");
    j++;
  } while (j <= 3);

  // Break and Continue
  print("\n--- Break and Continue ---");
  for (int k = 1; k <= 5; k++) {
    if (k == 3) {
      print("Skip number 3");
      continue; // skip 3
    }
    if (k == 5) {
      print("Stop loop at 5");
      break; // stop loop
    }
    print("k = $k");
  }

  // ================= Exception Handling =================
  print("\n--- Exception Handling ---");
  try {
    int result = 10 ~/ 0; // Integer division by zero
    print("Result: $result");
  } on IntegerDivisionByZeroException {
    print(" Cannot divide by zero!");
  } catch (e) {
    print(" Unexpected error: $e");
  } finally {
    print(" Exception handling completed.");
  }
}
