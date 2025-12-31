import 'dart:io';
import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Receive arguments from HomeScreen
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    final File image = args['image'];
    final String model = args['model'];

    // Simulate processing
    Future.delayed(const Duration(seconds: 2), () {
      // Navigate to ResultScreen with prediction data
      Navigator.pushReplacementNamed(
        context,
        AppRoutes.result,
        arguments: {
          'image': image,
          'model': model,
          'prediction': 'Healthy', // Mocked
          'confidence': 0.87, // Mocked
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/medical_bg.png', fit: BoxFit.cover),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/logo.png', width: 120),
              const SizedBox(height: 30),
              const CircularProgressIndicator(
                color: Colors.green,
                strokeWidth: 5,
              ),
              const SizedBox(height: 20),
              const Text(
                'Analyzing...',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
