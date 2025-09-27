import 'dart:io';
import 'package:tugas_1/helper.dart';

void main() {
  var calculator = Calculator();

  print('==== Calculator ====');
  stdout.write('Enter first number: ');
  double num1 = double.parse(stdin.readLineSync()!);

  stdout.write('Enter second number: ');
  double num2 = double.parse(stdin.readLineSync()!);

  print('\n select operation:');
  print('1. Addition (+)');
  print('2. Subtraction (-)');
  print('3. Multiplication (*)');
  print('4. Division (/)');

  stdout.write('Enter your choice (1-4): ');
  int choice = int.parse(stdin.readLineSync()!);

  double result;
  switch (choice) {
    case 1:
      result = calculator.add(num1, num2);
      print('Result: $num1 + $num2 = $result');
      break;
    case 2:
      result = calculator.subtract(num1, num2);
      print('Result: $num1 - $num2 = $result');
      break;
    case 3:
      result = calculator.multiply(num1, num2);
      print('Result: $num1 * $num2 = $result');
      break;
    case 4:
      try {
        result = calculator.divide(num1, num2);
        print('Result: $num1 / $num2 = $result');
      } catch (e) {
        print(e);
      }
      break;
    default:
      print('Invalid choice. Please select a valid operation.');
  }
}
