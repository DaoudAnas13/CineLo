import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../shared/providers.dart';

class CinemaListScreen extends ConsumerWidget {
  const CinemaListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cinemasAsync = ref.watch(cinemasProvider);
    
    return Scaffold(
      appBar: AppBar(title: const Text('Cinemas Nearby 📍')),
      body: cinemasAsync.when(
        data: (cinemas) => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: cinemas.length,
          itemBuilder: (context, index) {
            final c = cinemas[index];
            return Card(
              child: ListTile(
                leading: const Icon(Icons.location_on, color: Colors.red, size: 40),
                title: Text(c['name'] ?? 'Unknown Cinema'),
                subtitle: Text("${c['distance'] ?? 'N/A'} • ⭐ ${c['rating'] ?? 'N/A'}"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  context.push('/cinemas/details', extra: c['id'] as String);
                },
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
    );
  }
}