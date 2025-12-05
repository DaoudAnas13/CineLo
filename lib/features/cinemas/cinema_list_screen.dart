import 'package:flutter/material.dart';
import '../../data/mock/mock_data.dart';

class CinemaListScreen extends StatelessWidget {
  const CinemaListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cinemas = MockData.cinemas;
    return Scaffold(
      appBar: AppBar(title: const Text('Cinemas Nearby 📍')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: cinemas.length,
        itemBuilder: (context, index) {
          final c = cinemas[index];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.location_on, color: Colors.red, size: 40),
              title: Text(c['name']),
              subtitle: Text("${c['distance']} • ⭐ ${c['rating']}"),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {}, // Navigate to Cinema Details
            ),
          );
        },
      ),
    );
  }
}