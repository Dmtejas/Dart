void main() {
  String? name;
  name = "Elon Musk";
  name = null;
  //name = "Bill gates";
  // print(
  //   name!.length,
  // ); // --> This avoids the compile time error but definitely throws the runtime error
  print(
    name?.length,
  ); // --> If the value is null, print null, if not print the value

  //Handling null values
  print(name ?? "Guest");
}
