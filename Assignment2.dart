import 'dart:io';

void main() {
  while (true) {
    print("====================================");
    print("      SMART TEMPERATURE CONVERTER");
    print("====================================");

    print("1. Celsius to Fahrenheit");
    print("2. Fahrenheit to Celsius");
    print("3. Celsius to Kelvin");
    print("4. Kelvin to Celsius");
    print("5. Fahrenheit to Kelvin");
    print("6. Kelvin to Fahrenheit");
    print("7. Exit");

    stdout.write("Enter your choice: ");
    String? input = stdin.readLineSync();

    int? n = int.parse(stdin.readLineSync()!);

    if (n == null || n < 1 || n > 7) {
      print("Invalid choice! Please enter a number between 1 and 7.\n");
      continue;
    }

     if (n == 7) {
      print("\n====================================");
      print("            Thank You!");
      print("          Program Ended");
      print("====================================");
      break;
    }

    double result;

    if (n == 1) {
      // Celsius to Fahrenheit
      stdout.write("Enter temperature in Celsius: ");
      double cel = double.parse(stdin.readLineSync()!);

      result = (cel * 9 / 5) + 32;

      print("$cel°C = $result°F");
    } 
    
  }
}
