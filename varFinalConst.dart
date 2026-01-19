void main() {
  //Modern way of declaring and initializing variables in dart
  var integerValue =
      30; //dart identifies the type oof the value on the RHS and decides the type
  print("Integer variable usage using var : $integerValue");

  //Difference between final and const
  final DateTime finalValue = DateTime.now(); //It is a runtime constant
  print(
    "Current date and time, fount out using DateTime.now() --> $finalValue",
  );

  const int constValue = 40; //It is a compile time constant
  print("Example of const keyword --> $constValue");
}
