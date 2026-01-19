void main() {
  //Nullable variables or optional variables
  //Such variables can have two values --> String/int/double and null

  //int exampleInteger = null; //--> Can't do it anymore
  // int? exampleWithNullInteger =
  //     null; // --> This is allowed where we need to use ?

  var exampleVariableTakesDynamicAsType =
      null; // --> This variable will have the type dynamic, which creates runtime errors which we need to avoid it

  print(
    "Type assigned to the variable exampleVariableTakesDynamicAsType is : ${exampleVariableTakesDynamicAsType.runtimeType}",
  );

  String? name =
      null; // --> This is why ? along with static type mentioning is required
  print("Nullable string: $name");

  //The above string is equivalent to
  //String? shorterWayOfAssigningNull;
}
