import 'package:flutter/material.dart';

class LoadingScreen extends StatelessWidget {
  final Widget nextScreen;
  final int durationSeconds;

  const LoadingScreen({
    super.key,
    required this.nextScreen,
    this.durationSeconds = 2,
  });

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: durationSeconds), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => nextScreen),
      );
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png', height: 80),
            const SizedBox(height: 20),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
