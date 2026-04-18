import 'dart:io';
import 'dart:math';

double add(double a, double b) => a + b;
double subtract(double a, double b) => a - b;
double multiply(double a, double b) => a * b;
double divide(double a, double b) => b != 0 ? a / b : double.nan;

double power(double a, double b) => pow(a, b).toDouble();
double squareRoot(double a) => a >= 0 ? sqrt(a) : double.nan;

void main() {
  stdout.writeln("🧮 Scientific Calculator");

  while (true) {
    stdout.writeln("\nChoose Operation:");
    stdout.writeln("1. Add (+)");
    stdout.writeln("2. Subtract (-)");
    stdout.writeln("3. Multiply (*)");
    stdout.writeln("4. Divide (/)");
    stdout.writeln("5. Power (x^y)");
    stdout.writeln("6. Square Root (√x)");
    stdout.writeln("7. Exit");

    stdout.write("Enter choice: ");
    int choice = int.parse(stdin.readLineSync()!);

    if (choice == 7) {
      stdout.writeln("Goodbye!");
      break;
    }

    double num1, num2, result;

    switch (choice) {
      case 1:
        stdout.write("Enter first number: ");
        num1 = double.parse(stdin.readLineSync()!);
        stdout.write("Enter second number: ");
        num2 = double.parse(stdin.readLineSync()!);
        result = add(num1, num2);
        break;

      case 2:
        stdout.write("Enter first number: ");
        num1 = double.parse(stdin.readLineSync()!);
        stdout.write("Enter second number: ");
        num2 = double.parse(stdin.readLineSync()!);
        result = subtract(num1, num2);
        break;

      case 3:
        stdout.write("Enter first number: ");
        num1 = double.parse(stdin.readLineSync()!);
        stdout.write("Enter second number: ");
        num2 = double.parse(stdin.readLineSync()!);
        result = multiply(num1, num2);
        break;

      case 4:
        stdout.write("Enter first number: ");
        num1 = double.parse(stdin.readLineSync()!);
        stdout.write("Enter second number: ");
        num2 = double.parse(stdin.readLineSync()!);
        result = divide(num1, num2);
        break;

      case 5:
        stdout.write("Enter base: ");
        num1 = double.parse(stdin.readLineSync()!);
        stdout.write("Enter exponent: ");
        num2 = double.parse(stdin.readLineSync()!);
        result = power(num1, num2);
        break;

      case 6:
        stdout.write("Enter number: ");
        num1 = double.parse(stdin.readLineSync()!);
        result = squareRoot(num1);
        break;

      default:
        stdout.writeln("Invalid choice!");
        continue;
    }

    stdout.writeln("Result: $result");
  }
}