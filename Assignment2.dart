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
    } else if (n == 2) {
      // Fahrenheit to Celsius
      stdout.write("Enter temperature in Fahrenheit: ");
      double far = double.parse(stdin.readLineSync()!);

      result = (far - 32) * 5 / 9;

      print("$far°F = $result°C");
    } else if (n == 3) {
      // Celsius to Kelvin
      stdout.write("Enter temperature in Celsius: ");
      double cel = double.parse(stdin.readLineSync()!);

      result = cel + 273.15;

      print("$cel°C = $result K");
    } else if (n == 4) {
      // Kelvin to Celsius
      stdout.write("Enter temperature in Kelvin: ");
      double kel = double.parse(stdin.readLineSync()!);

      result = kel - 273.15;

      print("$kel K = $result°C");
    } else if (n == 5) {
      // Fahrenheit to Kelvin
      stdout.write("Enter temperature in Fahrenheit: ");
      double far = double.parse(stdin.readLineSync()!);

      result = (far - 32) * 5 / 9 + 273.15;

      print("$far°F = $result K");
    } else {
      // Kelvin to Fahrenheit
      stdout.write("Enter temperature in Kelvin: ");
      double kel = double.parse(stdin.readLineSync()!);

      result = (kel - 273.15) * 9 / 5 + 32;

      print("$kel K = $result°F");
    }

    stdout.write("\nDo you want to perform another conversion? (y/n): ");
    String? choice = stdin.readLineSync();

    if (choice== 'n') {
      print("\n====================================");
      print("            Thank You!");
      print("          Program Ended");
      print("====================================");
      break;
    }

    print("");
  }
}
