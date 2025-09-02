class User {
  late String name; // Will be assigned later

  void setName(String newName) {
    name = newName;
  }
}

void main() {
  var user = User();
  user.setName("Alice");
  print(user.name); // Works fine

  // Lazy initialization
  late String greeting = getGreeting();
  print("Greeting not used yet...");
  print(greeting); // Now getGreeting() is called
}

String getGreeting() {
  print("Function executed!");
  return "Hello, Dart!";
}
