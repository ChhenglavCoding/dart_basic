// ==========================================
// 📌 Asynchronous Programming in Dart
// ==========================================


// ------------------------------------------
// 1. Future in Dart
// ------------------------------------------
Future<String> fetchData() {
  // Simulate an async operation (like an API call)
  return Future.delayed(Duration(seconds: 2), () => " Data received!");
}

void demoFuture() {
  print("Fetching data...");
  fetchData().then((result) {
    print(result);
  });
  print("Request sent, waiting...");
}
/*
 Explanation:
- Future represents a value that will be available later.
- `Future.delayed` simulates a delay (like an HTTP request).
- `then()` is called when the Future completes.
*/


// ------------------------------------------
// 2. Async and Await in Dart
// ------------------------------------------
Future<String> getUser() async {
  await Future.delayed(Duration(seconds: 2));
  return " User: Chhenglav";
}

Future<void> demoAsyncAwait() async {
  print("Start async/await demo");
  String user = await getUser(); // waits here
  print(user);
  print("End async/await demo");
}
/*
 Explanation:
- `async` marks a function as asynchronous.
- `await` pauses until the future completes.
- Makes async code easier to read/write.
*/


// ------------------------------------------
// 3. Streams in Dart
// ------------------------------------------
Stream<int> countStream(int max) async* {
  for (int i = 1; i <= max; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield i; // emit values one by one
  }
}

Future<void> demoStreams() async {
  print("Stream started...");
  await for (var value in countStream(3)) {
    print("Stream emitted: $value");
  }
  print("Stream completed!");
}
/*
 Explanation:
- `async*` with `yield` generates a Stream.
- `await for` listens to stream values as they arrive.
*/


// ==========================================
// MAIN FUNCTION
// ==========================================
Future<void> main() async {
  print("=== Demo 1: Future ===");
  demoFuture();

  // Add a short delay to separate output clearly
  await Future.delayed(Duration(seconds: 3));

  print("\n=== Demo 2: Async & Await ===");
  await demoAsyncAwait();

  print("\n=== Demo 3: Streams ===");
  await demoStreams();
}
