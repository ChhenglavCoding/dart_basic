void main(){

  //Variable Types
  String name = 'chhenglav'; // for storing text value
  int age = 25; // for storing integer value
  num height = 1.70;  // for storing any type of number(both int and double)
  bool handsome = true; // for storing true or false value
  double salary = 2000; // for storing floating point values
  var anyValueStore = [12,"lav",true,12.3]; // for storing any value for all above
  print("Output all of variable type: "
      "\nString: $name"
      "\nint: $age"
      "\nnum: $height"
      "\nbool: $handsome"
      "\ndouble: $salary"
      "\nvar: $anyValueStore"
  );


  // Constant  is the type of variable whose value never changes.
  const cannotChange = 8888;
  // cannotChange = 9999; // not possible
  print("$cannotChange");


  // Naming convention like java also  name should start with lower-case
  String namingconvention = "No";  // it not standard way
  String namingConvention = "Yes"; // it is standard way
  const pi = 1;



}