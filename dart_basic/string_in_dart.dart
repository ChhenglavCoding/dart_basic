void main() {
  String name = "Dart Programming";
  String lang = "Dart";

  print("Original String: $name");
  print("Length: ${name.length}");
  print("Uppercase: ${name.toUpperCase()}");
  print("Lowercase: ${name.toLowerCase()}");
  print("Contains 'Dart'? ${name.contains(lang)}");
  print("Substring(0,4): ${name.substring(0, 4)}");
  print("Replace: ${name.replaceAll('Dart', 'Flutter')}");
  print("Split by space: ${name.split(" ")}");

  // String interpolation
  int year = 2025;
  print("I am learning $lang in $year!");
}
