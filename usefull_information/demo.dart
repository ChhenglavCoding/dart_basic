// ==========================================
//  Dart Essentials: Final vs Const, DateTime,
// Extension, and Backend Example
// ==========================================



// ------------------------------------------
// 1. Final vs Const in Dart
// ------------------------------------------
void demoFinalConst() {
  final name = "Alice"; // runtime constant
  const pi = 3.14;      // compile-time constant

  print("Final name: $name");
  print("Const pi: $pi");

  final now = DateTime.now(); //  allowed
  print("Final now: $now");

  // const now2 = DateTime.now(); //  error: not a compile-time constant
}
/*
 Explanation:
- final: Initialized once at runtime, cannot be reassigned.
- const: Compile-time constant, must be known at compile time.
- Use final for runtime values (like DateTime.now()).
- Use const for fixed values (like pi).
*/


// ------------------------------------------
// 2. DateTime in Dart
// ------------------------------------------
void demoDateTime() {
  var now = DateTime.now();
  print("Now: $now");

  var specific = DateTime(2025, 9, 2, 10, 30);
  print("Specific DateTime: $specific");

  var tomorrow = now.add(Duration(days: 1));
  print("Tomorrow: $tomorrow");

  var difference = tomorrow.difference(now);
  print("Difference: ${difference.inHours} hours");
}
/*
 Explanation:
- DateTime.now() → current system time.
- DateTime(year, month, day, hour, minute) → custom date/time.
- add(), subtract() → adjust dates.
- difference() → time difference between two DateTimes.
*/


// ------------------------------------------
// 3. Extension in Dart
// ------------------------------------------
extension StringExtensions on String {
  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  bool isEmail() => contains("@") && contains(".");
}

void demoExtension() {
  String name = "dart";
  print("Capitalized: ${name.capitalize()}"); // Dart

  String email = "test@example.com";
  print("Is valid email? ${email.isEmail()}");
}
/*
 Explanation:
- Extensions add new methods/properties to existing classes.
- Here we added capitalize() and isEmail() to String.
- Useful for utilities when you can’t modify a class directly.
*/


// ------------------------------------------
// 4. Backend in Dart (Shelf Example)
// ------------------------------------------
//  NOTE: To run this part, add `shelf` dependency in pubspec.yaml:
// dependencies:
//   shelf: ^1.4.1

/*
import 'dart:io';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;

void demoBackend() async {
  var handler = const Pipeline()
      .addMiddleware(logRequests())
      .addHandler(_echoRequest);

  var server = await io.serve(handler, InternetAddress.anyIPv4, 8080);
  print(' Server running on http://${server.address.host}:${server.port}');
}

Response _echoRequest(Request request) {
  return Response.ok('Hello from Dart backend! Path: ${request.url}');
}
*/
/*
 Explanation:
- shelf is a lightweight Dart web server framework.
- Pipeline → add middlewares like logging or CORS.
- io.serve → starts the server at port 8080.
- Visit http://localhost:8080 to test.
*/


// ==========================================
// MAIN FUNCTION
// ==========================================
void main() {
  print("=== Demo 1: Final vs Const ===");
  demoFinalConst();

  print("\n=== Demo 2: DateTime ===");
  demoDateTime();

  print("\n=== Demo 3: Extension ===");
  demoExtension();

  print("\n=== Demo 4: Backend ===");
  print(" Backend demo is commented out because it requires shelf package.");
  print("Uncomment demoBackend() and run with dependencies to start server.");
}
