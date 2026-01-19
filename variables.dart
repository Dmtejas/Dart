/*Two types of compilation is supported by Dart,

Just-In-Time --> Deveolopment and Ahead-of-time --> Deployment
Dart SDK --> It provides the tools to build an application 

*/
int sum(int a, int b) {
  return a + b;
}

void main() {
  print(
    "Hello...",
  ); //First code in Dart(Can use both double quotes and single quotes)

  //Operators can be used to explain the difference
  print(2 + 3); //Arithmetic addition
  print("2" + "2"); //String concatenation

  //Variables works just like java
  //Except --> dynamic <variable_name> = <value> (Although not recommended), The reason being that some of the type specific methods cannot be used

  dynamic a =
      10; //Not recommended because you don't get the type specific in-built methods to work with variables
  print(a);

  //Concatinating two strings
  //DART FOLLOWS BODMAS FOR ARITHMETIC OPERATORS
  print('3' * 3); //--> Prints 3, 3 times

  //Syntax to create a variable --> <datatype> variable_name = value
  int firstValue = 20, secondValue = 30;
  int addition = firstValue + secondValue;
  print(addition);

  //Integer
  int integerValue = 20;
  print("I am an integer: ${integerValue}");

  //Double
  double pointValue = 2.5;
  print("I am double number : ${pointValue}");

  //String
  String username = "Elon Musk";
  print("I am string: ${username}");

  //Boolean --> Similar to java
  bool isPrime = false;
  print("I am a boolean value: ${isPrime}");

  //NOTE --> Dart uses camelCase
}
