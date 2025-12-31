import 'dart:io';
import 'package:flutter/material.dart';
import '../routes/app_routes.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  // Mock history data (replace with backend later)
  final List<Map<String, dynamic>> _history = const [
    {
      'date': '2025-12-20',
      'image': 'assets/profile.png', // placeholder image
      'model': 'Model A',
      'prediction': 'Healthy',
      'confidence': 0.92,
    },
    {
      'date': '2025-12-19',
      'image': 'assets/profile.png',
      'model': 'Model B',
      'prediction': 'Infected',
      'confidence': 0.81,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("History")),
      body: _history.isEmpty
          ? const Center(
              child:
                  Text("No history available", style: TextStyle(fontSize: 18)))
          : ListView.builder(
              itemCount: _history.length,
              itemBuilder: (context, index) {
                final item = _history[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: const BorderSide(color: Colors.green, width: 1.5),
                  ),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(item['image'],
                          width: 50, height: 50, fit: BoxFit.cover),
                    ),
                    title: Text('${item['prediction']} (${item['model']})',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.green)),
                    subtitle: Text(
                        'Confidence: ${(item['confidence'] * 100).toStringAsFixed(1)}%\nDate: ${item['date']}'),
                    isThreeLine: true,
                    trailing:
                        const Icon(Icons.arrow_forward, color: Colors.green),
                    onTap: () {
                      // Open result screen with this history item
                      Navigator.pushNamed(
                        context,
                        AppRoutes.result,
                        arguments: {
                          'image':
                              File(''), // you can replace with actual image
                          'model': item['model'],
                          'prediction': item['prediction'],
                          'confidence': item['confidence'],
                        },
                      );
                    },
                  ),
                );
              },
            ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.green[900],
        unselectedItemColor: Colors.green[300],
        currentIndex: 1,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushNamed(context, AppRoutes.home);
              break;
            case 2:
              Navigator.pushNamed(context, AppRoutes.profile);
              break;
            case 3:
              Navigator.pushNamed(context, AppRoutes.settings);
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
