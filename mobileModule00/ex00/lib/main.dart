import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    final textSize = screenHeight * 0.05;
    final buttonHeight = screenHeight * 0.08;

    return MaterialApp(
      title: 'Exercise 00',
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'A simple text',
                style: TextStyle(fontSize: textSize),
              ),
              SizedBox(height: screenHeight * 0.05),
              ElevatedButton(
                onPressed: () {
                  print('Button pressed');
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(screenWidth * 0.6, buttonHeight),
                ),
                child: Text(
                  'Click here',
                  style: TextStyle(fontSize: textSize),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
