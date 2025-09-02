void main(){
  // Numbers [int, double,num]It represents numeric values
  int num1 = 10;
  double num2 = 12.5;
  num num3 = 50;
  num sum = num1 + num2 + num3;
  print(sum);


  // Strings [String] 	It represents a sequence of characters You can use single or double quotes to store string in dart.
  String myFullName = "Vorn Chhenglav";
  String myAddress = 'Kompong Cham';
  print("My name is ${myFullName.toUpperCase()}");
  print("My address is ${myAddress.toLowerCase()}");


  // Multi Line Using Single Quotes
  String paragraph = '''
  If you want to create a multi-line String in dart,
  then you can use triple quotes with either single or double quotation marks.
  ''';
  print(paragraph);

  // Convert String to int
  String strValue = "123";
  print(strValue.runtimeType);
  int intValue = int.parse(strValue);
  print(intValue.runtimeType);

  // Convert String to double
  String str = "1220";
  print(str.runtimeType);
  double dou = double.parse(str);
  print(dou);

  // Convert int to String
  int intValue1 = 1290;
  print("Type of one is $intValue1");
  String strValue1 = intValue1.toString();
  print("after convert is ${strValue1.runtimeType}");


  // Convert double to String
  double salary = 1200.00;
  String douToString = salary.toString();
  print(douToString.runtimeType);

  // Booleans [bool] It represents Boolean values true and false
  bool isMeHandsome = true;
  print("Yes you are handsome: $isMeHandsome");


  // Lists [List] it is an ordered group of items The list holds multiple values in a single variable. It is also called arrays. If you want to store multiple values without creating multiple variables, you can use a list.
  List<String> name = ['lin', "lav",'lang'];
  print(name);// output all list element
  print(name.length);// output length
  print(name.indexOf('lav'));// output index of element
  print(name[1]);//call element via index


  // Sets [Set] It is an unordered list of unique values of same types
  Set<int> studentId = {1,2,3,4,5,6,6};//Set doesn’t print duplicate items.
  print(studentId);
  print(studentId.length);
  print(studentId.indexed);
  print(studentId.isEmpty);

  //Maps [Map] It represents a set of values as key-value pairs
  Map<String,int> product = {"coca":10, "sting": 10}; //key not allow duplicate doesn’t print duplicate key
  print(product.keys);
  print(product);

  //Runes [runes] It represents Unicode values of String With runes, you can find Unicode values of String.
  String demoRun = "z";
  print(demoRun.runes);

  // Static Type: A language is statically typed if the data type of variables is known at compile time. Its main advantage is that the compiler can quickly check the issues and detect bugs.
    var value = 23;
   // value = "dart"; // error

  // Dynamic Type : A language is dynamically typed if the data type of variables is known at run time.
  dynamic dynamicValue = 20;
  dynamicValue = "dart";
  print(dynamicValue);

}
