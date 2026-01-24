import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../shared/providers.dart';

class CinemaListScreen extends ConsumerStatefulWidget {
  const CinemaListScreen({super.key});

  @override
  ConsumerState<CinemaListScreen> createState() => _CinemaListScreenState();
}

class _CinemaListScreenState extends ConsumerState<CinemaListScreen> {
  final _nameController = TextEditingController();
  final _distanceController = TextEditingController();
  final _ratingController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _distanceController.dispose();
    _ratingController.dispose();
    super.dispose();
  }

  void _showAddCinemaDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add a Cinema'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  hintText: 'Cinema Name',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _distanceController,
                decoration: InputDecoration(
                  hintText: 'Distance (e.g., 2.5 km)',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _ratingController,
                decoration: InputDecoration(
                  hintText: 'Rating (0-5)',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => _createCinema(context),
            child: const Text('Add Cinema'),
          ),
        ],
      ),
    );
  }

  Future<void> _createCinema(BuildContext context) async {
    final name = _nameController.text.trim();
    final distance = _distanceController.text.trim();
    final ratingText = _ratingController.text.trim();

    if (name.isEmpty || distance.isEmpty || ratingText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    try {
      final rating = double.parse(ratingText);

      await ref.read(createCinemaProvider({
        'name': name,
        'distance': distance,
        'rating': rating,
      }).future);

      if (mounted) {
        _nameController.clear();
        _distanceController.clear();
        _ratingController.clear();
        Navigator.pop(context);

        // Refresh the cinemas
        ref.refresh(cinemasProvider);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Cinema added successfully!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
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
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddCinemaDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}