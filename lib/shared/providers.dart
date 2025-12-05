import 'dart:developer' as developer;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/mock/mock_data.dart';
import '../data/models/movie_model.dart';

// --- Repositories (Simplified for brevity) ---

class MovieRepository {
  Future<List<Movie>> getNowPlaying() async {
    developer.log('Fetching now playing movies...', name: 'MovieRepository');
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate net lag
    developer.log('Got now playing movies', name: 'MovieRepository');
    return MockData.movies;
  }
}

class CommunityRepository {
  Future<List<Map<String, dynamic>>> getPosts() async {
    developer.log('Fetching community posts...', name: 'CommunityRepository');
    await Future.delayed(const Duration(milliseconds: 500));
    developer.log('Got community posts', name: 'CommunityRepository');
    return MockData.communityPosts;
  }
}

class ShopRepository {
  List<Map<String, dynamic>> getProducts() => MockData.products;
}

// --- Providers ---

final movieRepositoryProvider = Provider((ref) => MovieRepository());
final communityRepositoryProvider = Provider((ref) => CommunityRepository());
final shopRepositoryProvider = Provider((ref) => ShopRepository());

// Data Providers
final nowPlayingMoviesProvider = FutureProvider<List<Movie>>((ref) async {
  return ref.read(movieRepositoryProvider).getNowPlaying();
});

final communityPostsProvider = FutureProvider((ref) async {
  return ref.read(communityRepositoryProvider).getPosts();
});

// Cart State
class CartNotifier extends StateNotifier<List<Map<String, dynamic>>> {
  CartNotifier() : super([]);
  void addToCart(Map<String, dynamic> product) {
    developer.log('Adding to cart: ${product['name']}', name: 'CartNotifier');
    state = [...state, product];
  }

  void clearCart() {
    developer.log('Clearing cart', name: 'CartNotifier');
    state = [];
  }

  double get total {
    // The initial value of fold is 0.0 (a double) to ensure the sum is a double.
    // We cast the price to `num` to handle both int and double values from the data source.
    final totalValue = state.fold(0.0, (sum, item) {
      final price = item['price'] as num?; // Safely cast to num
      return sum + (price ?? 0); // Add price or 0 if null
    });
    developer.log('Calculating total: $totalValue', name: 'CartNotifier');
    return totalValue;
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<Map<String, dynamic>>>((ref) {
  return CartNotifier();
});