import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title:"ex02",
      debugShowCheckedModeBanner: false,
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatelessWidget {
  const CalculatorPage({super.key});

  Widget calcButton(String text, Color color, BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final buttonHeight = screenSize.height * 0.1;
    final buttonWidth = (screenSize.width - 60) / 5;

    return SizedBox(
      width: buttonWidth,
      height: buttonHeight,
      child: ElevatedButton(
        onPressed: () {
         print("Pressed $text");
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: EdgeInsets.zero,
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
      backgroundColor: Colors.blueGrey.shade800,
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
                      hintText: "0",
                      hintStyle: TextStyle(color: Colors.white),
                    ),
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
                      hintText: "0",
                      hintStyle: TextStyle(color: Colors.white),
                    ),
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
                          calcButton("7", Colors.blueGrey.shade200, context),
                          calcButton("8", Colors.blueGrey.shade200, context),
                          calcButton("9", Colors.blueGrey.shade200, context),
                          calcButton("C", Colors.red, context),
                          calcButton("AC", Colors.red, context),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          calcButton("4", Colors.blueGrey.shade200, context),
                          calcButton("5", Colors.blueGrey.shade200, context),
                          calcButton("6", Colors.blueGrey.shade200, context),
                          calcButton("+", Colors.white, context),
                          calcButton("-", Colors.white, context),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          calcButton("1", Colors.blueGrey.shade200, context),
                          calcButton("2", Colors.blueGrey.shade200, context),
                          calcButton("3", Colors.blueGrey.shade200, context),
                          calcButton("*", Colors.white, context),
                          calcButton("/", Colors.white, context),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          calcButton("0", Colors.blueGrey.shade200, context),
                          calcButton(".", Colors.blueGrey.shade200, context),
                          calcButton("00", Colors.blueGrey.shade200, context),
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
               )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
