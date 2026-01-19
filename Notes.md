# Dart Fundamentals - Complete Study Notes

## 1. Dart Compilation Modes

### Just-In-Time (JIT) Compilation
- **Used for**: Development phase
- **Benefits**: Fast development cycle with hot reload
- **When**: Running with `dart run` or during Flutter development

### Ahead-of-Time (AOT) Compilation
- **Used for**: Production/Deployment
- **Benefits**: Faster startup time, better performance
- **When**: Creating release builds

**Dart SDK**: Provides all necessary tools to build, compile, and run Dart applications

---

## 2. Basic Syntax & First Program

```dart
void main() {
  print("Hello World");  // Can use both ' and "
}
```

### Key Points:
- `main()` is the entry point of every Dart program
- Single and double quotes are interchangeable for strings
- Semicolons are mandatory at the end of statements

---

## 3. Operators in Dart

### Arithmetic Operators
```dart
print(2 + 3);      // 5 (addition)
print(10 - 5);     // 5 (subtraction)
print(4 * 3);      // 12 (multiplication)
print(10 / 3);     // 3.333... (division - returns double)
print(10 ~/ 3);    // 3 (integer division)
print(10 % 3);     // 1 (modulo/remainder)
```

**BODMAS Rule**: Dart follows standard mathematical order of operations

### String Operators
```dart
print("2" + "2");  // "22" (concatenation)
print("Hi" * 3);   // "HiHiHi" (repetition)
```

---

## 4. Variables & Data Types

### Explicit Type Declaration
```dart
int age = 25;
double price = 99.99;
String name = "Dart";
bool isActive = true;
```

### Data Types in Dart:
- **int**: Whole numbers (e.g., 42, -10)
- **double**: Decimal numbers (e.g., 3.14, -0.5)
- **String**: Text (e.g., "Hello", 'World')
- **bool**: true or false
- **dynamic**: Can hold any type (avoid when possible)

### Multiple Variable Declaration
```dart
int a = 10, b = 20, c = 30;
```

---

## 5. The `dynamic` Keyword

```dart
dynamic value = 10;
value = "Now I'm a string";  // No error, but risky!
```

### Problems with `dynamic`:
- Loses type-specific methods
- Runtime errors instead of compile-time errors
- IDE loses autocomplete capability
- **Recommendation**: Avoid unless absolutely necessary

---

## 6. Modern Variable Declaration with `var`

```dart
var number = 42;           // Inferred as int
var message = "Hello";     // Inferred as String
var pi = 3.14;            // Inferred as double
```

### How `var` Works:
- Dart automatically infers the type from the assigned value
- Once assigned, the type is fixed
- Cleaner syntax while maintaining type safety

```dart
var x = 10;
// x = "string";  // ERROR! x is now permanently int
```

---

## 7. Constants: `final` vs `const`

### `final` - Runtime Constant
```dart
final DateTime currentTime = DateTime.now();
final String name = getName();  // Can call functions
```
- Value determined at **runtime**
- Can be assigned result of function calls
- Cannot be reassigned after initialization

### `const` - Compile-Time Constant
```dart
const int maxUsers = 100;
const double pi = 3.14159;
```
- Value must be known at **compile time**
- Deeply immutable (entire object tree is constant)
- More memory efficient (shared instances)
- Cannot use function calls or runtime values

### Tricky Differences:
```dart
final list1 = [1, 2, 3];
list1.add(4);  // ALLOWED! List content can change

const list2 = [1, 2, 3];
// list2.add(4);  // ERROR! Completely immutable
```

---

## 8. String Manipulation

### String Interpolation
```dart
String name = "Tejas";
int age = 25;

print("My name is $name");              // Simple variable
print("Next year I'll be ${age + 1}");  // Expression in ${}
```

**Rules**:
- Use `$variableName` for simple variables
- Use `${expression}` for expressions or calculations

### Escaping Special Characters
```dart
String price = '\$12 only';     // Escape $ with \
String quote = 'It\'s fine';    // Escape ' with \
String path = 'C:\\Users\\Dart'; // Escape \ with \\
```

### Multi-line Strings
```dart
String multiLine = '''
This is line 1
This is line 2
This is line 3
''';

String anotherWay = """
Also works with
double quotes
""";
```

### String Concatenation Methods
```dart
// Method 1: + operator (not recommended)
String greeting = "Hello" + " " + "World";

// Method 2: String interpolation (recommended)
String greeting = "${hello} ${world}";

// Method 3: Adjacent strings
String greeting = "Hello" " " "World";  // Auto-concatenated
```

---

## 9. Null Safety (Important!)

### Nullable Types
```dart
String? name;           // Can be String or null
int? age;              // Can be int or null
bool? isActive;        // Can be bool or null
```

**Key Symbol**: The `?` after type makes it nullable

### Non-Nullable by Default
```dart
String name = "Dart";
// name = null;  // ERROR! Non-nullable types cannot be null
```

### Null Safety Operators

#### 1. Null-Aware Access (`?.`)
```dart
String? name = null;
print(name?.length);  // Prints: null (safe, no error)

name = "Dart";
print(name?.length);  // Prints: 4
```

#### 2. Null Assertion (`!`)
```dart
String? name = "Dart";
print(name!.length);  // 4 - asserts name is not null

name = null;
// print(name!.length);  // RUNTIME ERROR! Use carefully
```

**Warning**: Only use `!` when you're 100% certain value is not null

#### 3. Null-Coalescing (`??`)
```dart
String? name = null;
print(name ?? "Guest");  // Prints: "Guest"

name = "Tejas";
print(name ?? "Guest");  // Prints: "Tejas"
```

#### 4. Null-Aware Assignment (`??=`)
```dart
String? name;
name ??= "Default";  // Assigns only if name is null
print(name);  // "Default"

name ??= "Another";  // Does nothing, name already has value
print(name);  // Still "Default"
```

---

## 10. Type Inference Pitfalls

### Problem with `var` and `null`
```dart
var value = null;  // Type becomes 'dynamic' (bad!)
print(value.runtimeType);  // dynamic
```

### Correct Approach
```dart
String? value = null;  // Type is 'String?' (good!)
// OR
String? value;  // Implicitly null, type is String?
```

---

## 11. Additional Dart-Specific Concepts

### Cascade Notation (`..`)
```dart
var list = [1, 2, 3]
  ..add(4)
  ..add(5)
  ..remove(1);
// Performs multiple operations on same object
```

### Type Testing
```dart
var value = 42;
print(value is int);        // true
print(value is! String);    // true
print(value.runtimeType);   // int
```

### String Methods (Common)
```dart
String text = "  Dart Programming  ";
print(text.trim());              // "Dart Programming"
print(text.toUpperCase());       // "  DART PROGRAMMING  "
print(text.toLowerCase());       // "  dart programming  "
print(text.contains("Dart"));    // true
print(text.replaceAll("Dart", "Flutter")); // "  Flutter Programming  "
print(text.split(" "));          // List of words
```

### Number Methods
```dart
int num = -42;
print(num.abs());           // 42
print(num.isNegative);      // true
print(num.isEven);          // true

double pi = 3.14159;
print(pi.toStringAsFixed(2)); // "3.14"
print(pi.round());          // 3
print(pi.ceil());           // 4
print(pi.floor());          // 3
```

---

## 12. Best Practices & Style Guide

### Naming Conventions
- **Variables/Functions**: camelCase (`userName`, `calculateTotal`)
- **Classes**: PascalCase (`UserAccount`, `ShoppingCart`)
- **Constants**: lowerCamelCase with const (`maxRetries`, `defaultTimeout`)
- **Files**: snake_case (`user_profile.dart`, `home_page.dart`)

### Type Declaration Preferences
1. Use explicit types for public APIs and class members
2. Use `var` for local variables with obvious types
3. Use `final` for values that won't change
4. Use `const` for compile-time constants
5. Avoid `dynamic` unless absolutely necessary

### Null Safety Tips
- Make variables non-nullable by default
- Only use `?` when null is a valid state
- Prefer `??` over explicit null checks
- Use `late` keyword for non-nullable variables initialized later

```dart
late String description;  // Will be initialized before use

void initialize() {
  description = "Initialized!";
}
```

---

## 13. Common Errors & Solutions

### Error 1: Null Safety
```dart
// ERROR
String name;
print(name);  // Must be initialized

// SOLUTION 1
String name = "Default";

// SOLUTION 2
String? name;  // Nullable

// SOLUTION 3
late String name;  // Will initialize later
```

### Error 2: Type Mismatch
```dart
// ERROR
int age = "25";  // String assigned to int

// SOLUTION
int age = int.parse("25");  // Parse string to int
```

### Error 3: Constant Modification
```dart
// ERROR
const list = [1, 2, 3];
list.add(4);  // Can't modify const

// SOLUTION
final list = [1, 2, 3];  // Use final instead
list.add(4);  // OK
```

---

## Quick Reference Card

| Feature | Syntax | Example |
|---------|--------|---------|
| Variable | `type name = value;` | `int age = 25;` |
| Nullable | `type? name;` | `String? name;` |
| Type inference | `var name = value;` | `var count = 10;` |
| Interpolation | `$var or ${expr}` | `"Age: $age"` |
| Null check | `value ?? default` | `name ?? "Guest"` |
| Safe access | `value?.property` | `user?.name` |
| Runtime const | `final` | `final time = DateTime.now();` |
| Compile const | `const` | `const pi = 3.14;` |

---

## Tomorrow's Practice Exercises

1. Create variables of all basic types and print them
2. Practice string interpolation with complex expressions
3. Experiment with nullable and non-nullable variables
4. Try all null safety operators (`??`, `?.`, `!`, `??=`)
5. Compare `final` and `const` with different scenarios
6. Create multi-line strings and escape special characters

**Next Topics to Learn**: Functions, Control Flow (if/else, loops), Collections (List, Set, Map), Classes & Objects