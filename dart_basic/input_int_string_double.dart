import 'dart:io';
void main() {
  // ===== String Input =====
  stdout.write("Enter your name: ");
  String? name = stdin.readLineSync();

  // ===== Integer Input =====
  stdout.write("Enter your age: ");
  int age = int.parse(stdin.readLineSync()!);

  // ===== Double Input =====
  stdout.write("Enter your salary: ");
  double salary = double.parse(stdin.readLineSync()!);

  print("\n--- User Information ---");
  print("Name: $name");
  print("Age: $age");
  print("Salary: \$${salary.toStringAsFixed(2)}");
}