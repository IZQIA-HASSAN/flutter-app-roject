import 'dart:io';
import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final File image = ModalRoute.of(context)!.settings.arguments as File;

    return Scaffold(
      appBar: AppBar(title: const Text("Preview")),
      body: Column(
        children: [
          Expanded(child: Image.file(image)),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.loading,
                  arguments: image,
                );
              },
              child: const Text("Analyze"),
            ),
          ),
        ],
      ),
    );
  }
}
