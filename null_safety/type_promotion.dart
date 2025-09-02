void printLength(String? text) {
  if (text != null) {
    // Dart promotes `text` from String? → String
    print("Length: ${text.length}");
  } else {
    print("Text is null");
  }
}

void main() {
  printLength("Hello");
  printLength(null);
}
