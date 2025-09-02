// =======================================
// String and Number Utilities in Dart
// =======================================

import 'dart:math';       // For generating random numbers
import 'package:http/http.dart' as http; // For HTTP requests
import 'dart:convert';    // For decoding JSON (optional in HTTP)

// =======================================
// 1. Convert String to Int
// =======================================
// Description:
// Dart provides `int.parse()` to convert a String to an integer.
// If the string cannot be converted, it will throw a FormatException.

void stringToIntExample() {
  String numberStr = "123";
  int number = int.parse(numberStr);

  print("Original String: $numberStr");
  print("Converted to int: $number");
  // Explanation: "123" is converted into integer 123.
}

// =======================================
// 2. Generate Random Number
// =======================================
// Description:
// Use `Random()` from dart:math to generate random integers or doubles.

void randomNumberExample() {
  var random = Random();
  int randomInt = random.nextInt(100); // generates 0–99
  double randomDouble = random.nextDouble(); // 0.0–1.0

  print("Random integer (0–99): $randomInt");
  print("Random double (0.0–1.0): $randomDouble");
}

// =======================================
// 3. Capitalize First Character
// =======================================
// Description:
// Strings in Dart are immutable, but you can manipulate them by
// combining substrings.

String capitalizeFirst(String text) {
  if (text.isEmpty) return text;
  return text[0].toUpperCase() + text.substring(1);
}

void capitalizeExample() {
  String word = "dart";
  print("Original: $word");
  print("Capitalized: ${capitalizeFirst(word)}");
  // Explanation: First letter "d" becomes "D".
}

// =======================================
// 4. Make HTTP Request in Dart
// =======================================
// Description:
// Dart supports HTTP requests via `http` package.
// Example below shows a simple GET request.

Future<void> httpRequestExample() async {
  var url = Uri.parse('https://jsonplaceholder.typicode.com/todos/1');
  var response = await http.get(url);

  if (response.statusCode == 200) {
    var data = jsonDecode(response.body);
    print("HTTP GET Response:");
    print(data);
    // Explanation: The response is decoded from JSON into a Map.
  } else {
    print("Request failed with status: ${response.statusCode}");
  }
}

// =======================================
// 5. Reverse a List in Dart
// =======================================
// Description:
// You can use `.reversed` property or manipulate list with loop.

void reverseListExample() {
  List<int> numbers = [1, 2, 3, 4, 5];
  List<int> reversed = numbers.reversed.toList();

  print("Original List: $numbers");
  print("Reversed List: $reversed");
  // Explanation: `reversed` returns an iterable, so we convert it to a List.
}

// =======================================
// MAIN FUNCTION TO RUN ALL EXAMPLES
// =======================================

Future<void> main() async {
  print("=== Convert String to Int ===");
  stringToIntExample();

  print("\n=== Generate Random Number ===");
  randomNumberExample();

  print("\n=== Capitalize First Character ===");
  capitalizeExample();

  print("\n=== Make HTTP Request ===");
  await httpRequestExample();

  print("\n=== Reverse a List ===");
  reverseListExample();
}
