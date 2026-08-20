import 'package:flutter/material.dart';

class Calculator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String input = "0";
  double firstNumber = 0;
  String operation = "";

  void onButtonClick(String value) {
    setState(() {
      if (value == "C") {
        input = "0";
        firstNumber = 0;
        operation = "";
      } else if (value == "del") {
        if (input.length > 1) {
          input = input.substring(0, input.length - 1);
        } else {
          input = "0";
        }
      } else if (value == "+" ||
          value == "-" ||
          value == "×" ||
          value == "÷" ||
          value == "%") {
        firstNumber = double.parse(input);
        operation = value;
        input = "0";
      } else if (value == "=") {
        double secondNumber = double.parse(input);

        if (operation == "+") {
          input = (firstNumber + secondNumber).toString();
        } else if (operation == "-") {
          input = (firstNumber - secondNumber).toString();
        } else if (operation == "×") {
          input = (firstNumber * secondNumber).toString();
        } else if (operation == "÷") {
          if (secondNumber != 0) {
            input = (firstNumber / secondNumber).toString();
          } else {
            input = "Error";
          }
        } else if (operation == "%") {
          input = (firstNumber % secondNumber).toString();
        }

        operation = "";
      } else {
        if (input == "0") {
          input = value;
        } else {
          input += value;
        }
      }
    });
  }
  /*  String calculate(double first, double second, String operation) {
    double answer;

    switch (operation) {
      case "+":
        answer = first + second;
        break;

      case "-":
        answer = first - second;
        break;

      case "×":
        answer = first * second;
        break;

      case "÷":
        if (second == 0) {
          return "Error";
        }

        answer = first / second;
        break;

      case "%":
        answer = first % second;
        break;

      default:
        return "Error";
    }

    if (answer == answer.roundToDouble()) {
      return answer.toInt().toString();
    }

    return answer.toString();
  }
 */

  Widget btn(String text, Color color) {
    bool isOperator =
        color == Colors.blue.shade600 || color == Colors.blue.shade800;

    bool isClear = text == "C";

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: SizedBox(
          height: 70,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: color,
              foregroundColor: isOperator
                  ? Colors.black
                  : isClear
                  ? Colors.red.shade600
                  : const Color(0xFF172B4D),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: () => onButtonClick(text),
            child: Text(
              text,
              style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.calculate_rounded,
                      color: Colors.blue.shade700,
                      size: 28,
                    ),
                  ),

                  const SizedBox(width: 12),

                  const Text(
                    "Calculator",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF172B4D),
                    ),
                  ),
                ],
              ),
            ),

            // Display
            Expanded(
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      input,
                      style: TextStyle(
                        fontSize: 24,
                        color: Colors.blueGrey.shade400,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      input,
                      style: const TextStyle(
                        fontSize: 50,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Buttons
            Column(
              children: [
                Row(
                  children: [
                    btn("C", Colors.red.shade50),
                    btn("del", Colors.blue.shade50),
                    btn("%", Colors.blue.shade50),
                    btn("÷", Colors.blue.shade600),
                  ],
                ),

                Row(
                  children: [
                    btn("7", Colors.grey.shade100),
                    btn("8", Colors.grey.shade100),
                    btn("9", Colors.grey.shade100),
                    btn("×", Colors.blue.shade600),
                  ],
                ),

                Row(
                  children: [
                    btn("4", Colors.grey.shade100),
                    btn("5", Colors.grey.shade100),
                    btn("6", Colors.grey.shade100),
                    btn("-", Colors.blue.shade600),
                  ],
                ),

                Row(
                  children: [
                    btn("1", Colors.grey.shade100),
                    btn("2", Colors.grey.shade100),
                    btn("3", Colors.grey.shade100),
                    btn("+", Colors.blue.shade600),
                  ],
                ),

                Row(
                  children: [
                    btn("0", Colors.grey.shade100),
                    btn(".", Colors.grey.shade100),
                    btn("=", Colors.blue.shade800),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
