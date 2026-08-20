import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'calculator.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IntroductionScreen(
        curve: Curves.easeInOut,
        pages: [
          PageViewModel(
            title: "Faith Tolu Calculator",
            body: "Perform your calculations quickly and easily.",
            image: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 1000),
              curve: Curves.elasticOut,
              builder: (context, value, child) {
                return Transform.scale(scale: value, child: child);
              },
              child: const Icon(
                Icons.calculate_rounded,
                size: 120,
                color: Colors.blue,
              ),
            ),
            decoration: const PageDecoration(
              titleTextStyle: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF172B4D),
              ),
              bodyTextStyle: TextStyle(fontSize: 17, color: Colors.blueGrey),
            ),
          ),

          PageViewModel(
            title: "Simple & Fast",
            body:
                "Add, subtract, multiply, divide and calculate percentages with ease.",
            image: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 1000),
              curve: Curves.elasticOut,
              builder: (context, value, child) {
                return Transform.scale(scale: value, child: child);
              },
              child: const Icon(
                Icons.speed_rounded,
                size: 120,
                color: Colors.blue,
              ),
            ),
          ),

          PageViewModel(
            title: "Let's Calculate!",
            body: "Everything you need for quick everyday calculations.",
            image: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 1000),
              curve: Curves.elasticOut,
              builder: (context, value, child) {
                return Transform.scale(scale: value, child: child);
              },
              child: const Icon(
                Icons.done_all_rounded,
                size: 120,
                color: Colors.blue,
              ),
            ),
          ),
        ],

        showSkipButton: true,
        showBackButton: true,

        back: const Icon(Icons.arrow_back, color: Colors.blue),

        skip: const Text("Skip", style: TextStyle(color: Colors.blue)),

        next: const Icon(Icons.arrow_forward, color: Colors.blue),

        done: const Text(
          "Start",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
        ),

        onDone: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => CalculatorScreen()),
          );
        },

        onSkip: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => CalculatorScreen()),
          );
        },

        dotsDecorator: const DotsDecorator(
          activeColor: Colors.blue,
          size: Size(8, 8),
          activeSize: Size(20, 8),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
        ),
      ),
    );
  }
}
