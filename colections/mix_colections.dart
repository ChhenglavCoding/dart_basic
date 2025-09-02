void main() {
  // ================= List =================
  print("--- List Example ---");
  List<String> fruits = ["Apple", "Banana", "Mango"];
  fruits.add("Orange"); // add element
  fruits.remove("Banana"); // remove element
  print("Fruits List: $fruits");
  print("First Fruit: ${fruits[0]}");
  print("List Length: ${fruits.length}");
  print("Uppercase Fruits: ${fruits.map((f) => f.toUpperCase()).toList()}");

  // ================= Set =================
  print("\n--- Set Example ---");
  Set<int> numbers = {1, 2, 3, 3, 4, 5}; // duplicates ignored
  numbers.add(6);
  numbers.remove(2);
  print("Numbers Set: $numbers");
  print("Contains 3? ${numbers.contains(3)}");

  // ================= Map =================
  print("\n--- Map Example ---");
  Map<String, String> capitals = {
    "Cambodia": "Phnom Penh",
    "Japan": "Tokyo",
    "France": "Paris"
  };
  capitals["USA"] = "Washington D.C."; // add
  capitals.remove("France"); // remove
  print("Capitals Map: $capitals");
  print("Capital of Japan: ${capitals["Japan"]}");
  print("Keys: ${capitals.keys}");
  print("Values: ${capitals.values}");

  // ================= Where (filter) =================
  print("\n--- Where Example ---");
  List<int> nums = [1, 2, 3, 4, 5, 6, 7, 8, 9];
  var evens = nums.where((n) => n % 2 == 0); // filter even numbers
  var greaterThanFive = nums.where((n) => n > 5);
  print("Even Numbers: $evens");
  print("Numbers > 5: $greaterThanFive");
}
