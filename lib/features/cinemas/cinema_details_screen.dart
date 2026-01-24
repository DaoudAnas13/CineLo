import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'dart:math';
import '../../shared/providers.dart';

// Hard-coded cinema descriptions
const List<String> cinemaDescriptions = [
  'Experience cutting-edge cinema technology with our state-of-the-art projection systems and immersive surround sound. Our theaters are equipped with premium seating for maximum comfort and entertainment.',
  'Discover the ultimate movie experience at our world-class cinema. Enjoy gourmet snacks, luxury recliners, and the latest blockbusters in stunning 4K resolution with Dolby Atmos sound.',
  'Your destination for unforgettable entertainment. Our cinema features premium IMAX screens, comfortable seating, and a wide selection of movies for the whole family. Come enjoy movie magic!',
  'Escape into a world of cinema excellence. With multiple screens, digital projection, and crystal-clear audio, we bring your favorite stories to life in spectacular fashion.',
  'The finest cinema experience awaits you. From indie films to blockbusters, we screen the best movies in comfortable surroundings with friendly staff and excellent refreshments.',
  'Step into our cinema and experience movies like never before. Premium facilities, exceptional service, and a passion for cinema make every visit unforgettable.',
];

class CinemaDetailsScreen extends ConsumerWidget {
  final String cinemaId;

  const CinemaDetailsScreen({super.key, required this.cinemaId});

  void _deleteCinema(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Cinema'),
        content: const Text('Are you sure you want to delete this cinema?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                await ref.read(deleteCinemaProvider(cinemaId).future);
                if (context.mounted) {
                  // Refresh the cinemas list
                  ref.refresh(cinemasProvider);
                  Navigator.pop(context);
                  context.pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Cinema deleted successfully!')),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error deleting cinema: $e')),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cinemaAsync = ref.watch(cinemaDetailsProvider(cinemaId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cinema Details'),
        elevation: 0,
      ),
      body: cinemaAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error: $error'),
            ],
          ),
        ),
        data: (cinema) {
          final randomDescription =
              cinemaDescriptions[Random().nextInt(cinemaDescriptions.length)];
          final rating = (cinema['rating'] as num?)?.toInt() ?? 0;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Cinema Name and Rating
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            cinema['name'] ?? 'Unknown Cinema',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.amber.shade100,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.star, color: Colors.amber),
                                    const SizedBox(width: 4),
                                    Text(
                                      '$rating/5',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,                                        color: Colors.black,                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.blue.shade100,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.location_on,
                                        color: Colors.blue),
                                    const SizedBox(width: 4),
                                    Text(
                                      cinema['distance'] ?? 'N/A',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,                                        color: Colors.black,                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Description
                  const Text(
                    'About This Cinema',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    randomDescription,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Action Buttons
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.bookmark),
                      label: const Text('Save to Favorites'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.phone),
                      label: const Text('Call Cinema'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () => _deleteCinema(context, ref),
                      icon: const Icon(Icons.delete),
                      label: const Text('Delete Cinema'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade100,
                        foregroundColor: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
