void main() {
  String greeting = "Hello, good morning";

  //greeting = greeting + "Tejas"; // Not recommended

  greeting = "${greeting} Tejas"; // --> String interpolation
  print(greeting);

  //Escaping the dollar importance
  String escapingDollar = '\$12 only';
  print(
    "Escaping dollar sign as a character inside the string : $escapingDollar",
  );

  //Assigning strings in multiline
  String multiLineString = ''' Hii this is the first line
  Hello world
''';

  print(
    "Example for a multiline string using '''<String>''' 9Similar to python : \n $multiLineString",
  );
}
