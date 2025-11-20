import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:"calculater_app",
      debugShowCheckedModeBanner: false,
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String expression = '';
  String result = '';
  bool isEqualPressed = false;

  final TextEditingController expressionController = TextEditingController();
  final TextEditingController resultController = TextEditingController();

  void buttonPressed(String text) {
    setState(() {
      print("button pressed: $text");
      if (text == 'AC') {
        expression = '';
        result = '';
        expressionController.text = expression;
        resultController.text = result;
      }
      else if (text == 'C') {
        if (expression.isNotEmpty) {
          expression = expression.substring(0, expression.length - 1);
          expressionController.text = expression;
        }
      }
      else if (text == '=') {
        try {
          Parser p = Parser();
          Expression parsedExp = p.parse(expression);
          ContextModel cm = ContextModel();
          double eval = parsedExp.evaluate(EvaluationType.REAL, cm);

          if (eval.isInfinite) {
            result = 'Cannot divide by 0';
          } else {
            if (eval % 1 == 0) {
              result = eval.toInt().toString();
            } else {
              result = eval.toString();
            }
          }
          resultController.text = result;
          isEqualPressed = true;
        } catch (e) {
          result = 'Error';
          resultController.text = result;
        }
      }
      else {
      if ('+-*/'.contains(text)) {
      if (expression.isEmpty && text == '-') {
          expression = '-';
          isEqualPressed = false;
          expressionController.text = expression;
          return;
        }

      if (expression.isEmpty && text != '-') return;

      if ('+-*/'.contains(expression[expression.length - 1])) {
        expression = expression.substring(0, expression.length - 1) + text;
      } 
      else 
      {
        expression += text;
      }

  isEqualPressed = false;
  expressionController.text = expression;
}



        else if (text == '.') {
          String lastNumber = expression.split(RegExp(r'[+\-*/]')).last;
          if (lastNumber.contains('.')) return;
          if (lastNumber.isEmpty) {
            expression += '0.';
          } else {
            expression += '.';
          }
          isEqualPressed = false;
        }
        else {
          if (isEqualPressed) {
            expression = text;
            isEqualPressed = false;
          } else {
            expression += text;
          }
        }
        expressionController.text = expression;
      }
    });
  }

  Widget calcButton(String text, Color color, BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final buttonHeight = screenSize.height * 0.1;
    final buttonWidth = (screenSize.width - 60) / 5;

    return SizedBox(
      width: buttonWidth,
      height: buttonHeight,
      child: ElevatedButton(
        onPressed: () => buttonPressed(text),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blueGrey,
          shadowColor: Colors.transparent,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: buttonHeight * 0.4, color: color),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final textFieldFontSize = screenHeight * 0.03;

    return Scaffold(
      backgroundColor: Colors.blueGrey.shade900,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        title: const Text("Calculator"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          height: screenHeight,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: screenHeight * 0.11,
                  child: TextField(
                    textAlign: TextAlign.right,
                    style: TextStyle(color: Colors.white, fontSize: textFieldFontSize),
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.only(right: 12.0),
                      border: InputBorder.none,
                    ),
                    controller: expressionController,
                  ),
                ),
                SizedBox(
                  height: screenHeight * 0.11,
                  child: TextField(
                    textAlign: TextAlign.right,
                    style: TextStyle(color: Colors.white, fontSize: textFieldFontSize),
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.only(right: 12.0),
                      border: InputBorder.none,
                    ),
                    controller: resultController,
                  ),
                ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                color: Colors.blueGrey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        calcButton("7", Colors.white, context),
                        calcButton("8", Colors.white, context),
                        calcButton("9", Colors.white, context),
                        calcButton("C", Colors.red, context),
                        calcButton("AC", Colors.red, context),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        calcButton("4", Colors.white, context),
                        calcButton("5", Colors.white, context),
                        calcButton("6", Colors.white, context),
                        calcButton("+", Colors.white, context),
                        calcButton("-", Colors.white, context),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        calcButton("1", Colors.white, context),
                        calcButton("2", Colors.white, context),
                        calcButton("3", Colors.white, context),
                        calcButton("*", Colors.white, context),
                        calcButton("/", Colors.white, context),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        calcButton("0", Colors.white, context),
                        calcButton(".", Colors.white, context),
                        calcButton("00", Colors.white, context),
                        calcButton("=", Colors.white, context),
                        SizedBox(
                          width: (screenWidth - 60) / 5,
                          height: screenHeight * 0.1,
                         ),
                        ],
                      ),
                    ],
                  ),
               ),
                ),
                    ],
            ),
          ),
        ),
      ),
    );
  }
}



 