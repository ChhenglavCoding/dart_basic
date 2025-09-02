import 'dart:io';

void main() async {
  // File path
  String path = "example.txt";

  // ================= Write File =================
  File file = File(path);
  await file.writeAsString("Hello Dart!\nWelcome to file operations.");
  print(" File written: $path");

  // ================= Read File =================
  try {
    String contents = await file.readAsString();
    print("\n--- File Contents ---");
    print(contents);
  } catch (e) {
    print(" Error reading file: $e");
  }

  // ================= Delete File =================
  try {
    if (await file.exists()) {
      await file.delete();
      print("\n File deleted: $path");
    } else {
      print("\n File does not exist.");
    }
  } catch (e) {
    print(" Error deleting file: $e");
  }
}
