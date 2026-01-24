import 'dart:convert';
import 'dart:developer' as developer;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../data/mock/mock_data.dart';
import '../data/models/movie_model.dart';
import '../data/models/ticket_model.dart';
import '../data/models/post_model.dart';

// --- Repositories (Simplified for brevity) ---

class MovieRepository {
  final String baseUrl = 'http://localhost:8000/api';

  Future<List<Movie>> getNowPlaying({int skip = 0, int limit = 10}) async {
    developer.log('Fetching now playing movies from API...', name: 'MovieRepository');
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/movies?skip=$skip&limit=$limit'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        developer.log('Got now playing movies', name: 'MovieRepository');
        final List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((movie) => Movie.fromJson(movie as Map<String, dynamic>)).toList();
      } else {
        developer.log('Failed to fetch movies: ${response.statusCode}', name: 'MovieRepository');
        throw Exception('Failed to load movies: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error fetching movies: $e', name: 'MovieRepository');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> createMovie({
    required String title,
    required String posterUrl,
    required String synopsis,
    required double rating,
    required List<String> genres,
  }) async {
    developer.log('Creating new movie...', name: 'MovieRepository');
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/movies'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'title': title,
          'poster_url': posterUrl,
          'synopsis': synopsis,
          'rating': rating,
          'genres': genres,
        }),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200 || response.statusCode == 201) {
        developer.log('Movie created successfully', name: 'MovieRepository');
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return jsonData;
      } else {
        developer.log('Failed to create movie: ${response.statusCode}', name: 'MovieRepository');
        throw Exception('Failed to create movie: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error creating movie: $e', name: 'MovieRepository');
      rethrow;
    }
  }

  Future<void> deleteMovie(String movieId) async {
    developer.log('Deleting movie $movieId...', name: 'MovieRepository');
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/movies/$movieId'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200 || response.statusCode == 204) {
        developer.log('Movie deleted successfully', name: 'MovieRepository');
      } else {
        developer.log('Failed to delete movie: ${response.statusCode}', name: 'MovieRepository');
        throw Exception('Failed to delete movie: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error deleting movie: $e', name: 'MovieRepository');
      rethrow;
    }
  }
}

class CommunityRepository {
  final String baseUrl = 'http://localhost:8000/api';

  Future<List<Map<String, dynamic>>> getPosts({int skip = 0, int limit = 10}) async {
    developer.log('Fetching community posts from API...', name: 'CommunityRepository');
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/posts?skip=$skip&limit=$limit'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        developer.log('Got community posts', name: 'CommunityRepository');
        final List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((post) => Map<String, dynamic>.from(post as Map)).toList();
      } else {
        developer.log('Failed to fetch posts: ${response.statusCode}', name: 'CommunityRepository');
        throw Exception('Failed to load posts: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error fetching posts: $e', name: 'CommunityRepository');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> createPost({
    required String username,
    required String content,
  }) async {
    developer.log('Creating new post...', name: 'CommunityRepository');
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/posts'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'content': content,
          'likes': 0,
        }),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200 || response.statusCode == 201) {
        developer.log('Post created successfully', name: 'CommunityRepository');
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return jsonData;
      } else {
        developer.log('Failed to create post: ${response.statusCode}', name: 'CommunityRepository');
        throw Exception('Failed to create post: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error creating post: $e', name: 'CommunityRepository');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> updatePostLikes({
    required dynamic postId,
    required int likes,
  }) async {
    developer.log('Updating post likes...', name: 'CommunityRepository');
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/posts/$postId'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'likes': likes}),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        developer.log('Post likes updated successfully', name: 'CommunityRepository');
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return jsonData;
      } else {
        developer.log('Failed to update post: ${response.statusCode}', name: 'CommunityRepository');
        throw Exception('Failed to update post: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error updating post: $e', name: 'CommunityRepository');
      rethrow;
    }
  }

  Future<void> deletePost(String postId) async {
    developer.log('Deleting post $postId...', name: 'CommunityRepository');
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/posts/$postId'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200 || response.statusCode == 204) {
        developer.log('Post deleted successfully', name: 'CommunityRepository');
      } else {
        developer.log('Failed to delete post: ${response.statusCode}', name: 'CommunityRepository');
        throw Exception('Failed to delete post: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error deleting post: $e', name: 'CommunityRepository');
      rethrow;
    }
  }
}

class ShopRepository {
  final String baseUrl = 'http://localhost:8000/api';

  Future<List<Map<String, dynamic>>> getProducts({int skip = 0, int limit = 10}) async {
    developer.log('Fetching products from API...', name: 'ShopRepository');
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products?skip=$skip&limit=$limit'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        developer.log('Got products', name: 'ShopRepository');
        final List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((product) => Map<String, dynamic>.from(product as Map)).toList();
      } else {
        developer.log('Failed to fetch products: ${response.statusCode}', name: 'ShopRepository');
        throw Exception('Failed to load products: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error fetching products: $e', name: 'ShopRepository');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> createProduct({
    required String name,
    required double price,
    required String image,
  }) async {
    developer.log('Creating new product...', name: 'ShopRepository');
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/products'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'price': price,
          'image': image,
        }),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200 || response.statusCode == 201) {
        developer.log('Product created successfully', name: 'ShopRepository');
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return jsonData;
      } else {
        developer.log('Failed to create product: ${response.statusCode}', name: 'ShopRepository');
        throw Exception('Failed to create product: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error creating product: $e', name: 'ShopRepository');
      rethrow;
    }
  }

  Future<void> deleteProduct(String productId) async {
    developer.log('Deleting product $productId...', name: 'ShopRepository');
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/products/$productId'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200 || response.statusCode == 204) {
        developer.log('Product deleted successfully', name: 'ShopRepository');
      } else {
        developer.log('Failed to delete product: ${response.statusCode}', name: 'ShopRepository');
        throw Exception('Failed to delete product: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error deleting product: $e', name: 'ShopRepository');
      rethrow;
    }
  }
}

class CinemaRepository {
  final String baseUrl = 'http://localhost:8000/api';

  Future<List<Map<String, dynamic>>> getCinemas({int skip = 0, int limit = 10}) async {
    developer.log('Fetching cinemas from API...', name: 'CinemaRepository');
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/cinemas?skip=$skip&limit=$limit'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        developer.log('Got cinemas', name: 'CinemaRepository');
        final List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((cinema) => Map<String, dynamic>.from(cinema as Map)).toList();
      } else {
        developer.log('Failed to fetch cinemas: ${response.statusCode}', name: 'CinemaRepository');
        throw Exception('Failed to load cinemas: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error fetching cinemas: $e', name: 'CinemaRepository');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getCinemaDetails(String cinemaId) async {
    developer.log('Fetching cinema details for $cinemaId...', name: 'CinemaRepository');
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/cinemas/$cinemaId'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        developer.log('Got cinema details', name: 'CinemaRepository');
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return jsonData;
      } else {
        developer.log('Failed to fetch cinema details: ${response.statusCode}', name: 'CinemaRepository');
        throw Exception('Failed to load cinema details: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error fetching cinema details: $e', name: 'CinemaRepository');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> createCinema({
    required String name,
    required String distance,
    required double rating,
  }) async {
    developer.log('Creating new cinema...', name: 'CinemaRepository');
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/cinemas'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'distance': distance,
          'rating': rating,
        }),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200 || response.statusCode == 201) {
        developer.log('Cinema created successfully', name: 'CinemaRepository');
        final Map<String, dynamic> jsonData = jsonDecode(response.body);
        return jsonData;
      } else {
        developer.log('Failed to create cinema: ${response.statusCode}', name: 'CinemaRepository');
        throw Exception('Failed to create cinema: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error creating cinema: $e', name: 'CinemaRepository');
      rethrow;
    }
  }

  Future<void> deleteCinema(String cinemaId) async {
    developer.log('Deleting cinema $cinemaId...', name: 'CinemaRepository');
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/cinemas/$cinemaId'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200 || response.statusCode == 204) {
        developer.log('Cinema deleted successfully', name: 'CinemaRepository');
      } else {
        developer.log('Failed to delete cinema: ${response.statusCode}', name: 'CinemaRepository');
        throw Exception('Failed to delete cinema: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error deleting cinema: $e', name: 'CinemaRepository');
      rethrow;
    }
  }
}

class QuizRepository {
  final String baseUrl = 'http://localhost:8000/api';

  Future<List<Map<String, dynamic>>> getQuizzes({int skip = 0, int limit = 10}) async {
    developer.log('Fetching quizzes from API...', name: 'QuizRepository');
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/quizzes?skip=$skip&limit=$limit'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        developer.log('Got quizzes', name: 'QuizRepository');
        final List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((quiz) => Map<String, dynamic>.from(quiz as Map)).toList();
      } else {
        developer.log('Failed to fetch quizzes: ${response.statusCode}', name: 'QuizRepository');
        throw Exception('Failed to load quizzes: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error fetching quizzes: $e', name: 'QuizRepository');
      rethrow;
    }
  }
}

class TicketRepository {
  final String baseUrl = 'http://localhost:8000/api';

  Future<List<Ticket>> getTickets({int skip = 0, int limit = 10}) async {
    developer.log('Fetching tickets from API...', name: 'TicketRepository');
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/tickets?skip=$skip&limit=$limit'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        developer.log('Got tickets', name: 'TicketRepository');
        final List<dynamic> jsonData = jsonDecode(response.body);
        return jsonData.map((ticket) => Ticket.fromJson(ticket as Map<String, dynamic>)).toList();
      } else {
        developer.log('Failed to fetch tickets: ${response.statusCode}', name: 'TicketRepository');
        throw Exception('Failed to load tickets: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error fetching tickets: $e', name: 'TicketRepository');
      rethrow;
    }
  }
}

// --- Providers ---

final movieRepositoryProvider = Provider((ref) => MovieRepository());
final communityRepositoryProvider = Provider((ref) => CommunityRepository());
final shopRepositoryProvider = Provider((ref) => ShopRepository());
final cinemaRepositoryProvider = Provider((ref) => CinemaRepository());
final quizRepositoryProvider = Provider((ref) => QuizRepository());
final ticketRepositoryProvider = Provider((ref) => TicketRepository());

// Data Providers
final nowPlayingMoviesProvider = FutureProvider<List<Movie>>((ref) async {
  return ref.read(movieRepositoryProvider).getNowPlaying(skip: 0, limit: 10);
});

final createMovieProvider = FutureProvider.family<Map<String, dynamic>, Map<String, dynamic>>((ref, movieData) async {
  return ref.read(movieRepositoryProvider).createMovie(
    title: movieData['title'] as String,
    posterUrl: movieData['posterUrl'] as String,
    synopsis: movieData['synopsis'] as String,
    rating: movieData['rating'] as double,
    genres: List<String>.from(movieData['genres'] as List),
  );
});

final deleteMovieProvider = FutureProvider.family<void, String>((ref, movieId) async {
  return ref.read(movieRepositoryProvider).deleteMovie(movieId);
});

final communityPostsProvider = FutureProvider((ref) async {
  return ref.read(communityRepositoryProvider).getPosts(skip: 0, limit: 10);
});

final createPostProvider = FutureProvider.family<Map<String, dynamic>, Map<String, String>>((ref, postData) async {
  return ref.read(communityRepositoryProvider).createPost(
    username: postData['username']!,
    content: postData['content']!,
  );
});

final cinemasProvider = FutureProvider((ref) async {
  return ref.read(cinemaRepositoryProvider).getCinemas(skip: 0, limit: 10);
});

final cinemaDetailsProvider = FutureProvider.family<Map<String, dynamic>, String>((ref, cinemaId) async {
  return ref.read(cinemaRepositoryProvider).getCinemaDetails(cinemaId);
});

final createCinemaProvider = FutureProvider.family<Map<String, dynamic>, Map<String, dynamic>>((ref, cinemaData) async {
  return ref.read(cinemaRepositoryProvider).createCinema(
    name: cinemaData['name'] as String,
    distance: cinemaData['distance'] as String,
    rating: cinemaData['rating'] as double,
  );
});

final deleteCinemaProvider = FutureProvider.family<void, String>((ref, cinemaId) async {
  return ref.read(cinemaRepositoryProvider).deleteCinema(cinemaId);
});

final productsProvider = FutureProvider((ref) async {
  return ref.read(shopRepositoryProvider).getProducts(skip: 0, limit: 10);
});

final createProductProvider = FutureProvider.family<Map<String, dynamic>, Map<String, dynamic>>((ref, productData) async {
  return ref.read(shopRepositoryProvider).createProduct(
    name: productData['name'] as String,
    price: productData['price'] as double,
    image: productData['image'] as String,
  );
});

final deleteProductProvider = FutureProvider.family<void, String>((ref, productName) async {
  return ref.read(shopRepositoryProvider).deleteProduct(productName);
});

final quizzesProvider = FutureProvider((ref) async {
  return ref.read(quizRepositoryProvider).getQuizzes(skip: 0, limit: 10);
});

final ticketsProvider = FutureProvider<List<Ticket>>((ref) async {
  return ref.read(ticketRepositoryProvider).getTickets(skip: 0, limit: 10);
});

// Liked Posts State
final likedPostsProvider = StateProvider<Set<dynamic>>((ref) {
  return {};
});

// Update post likes provider
final updatePostLikesProvider = FutureProvider.family<Map<String, dynamic>, Map<String, dynamic>>((ref, params) async {
  final postId = params['postId'];
  final likes = params['likes'] as int;
  return ref.read(communityRepositoryProvider).updatePostLikes(postId: postId, likes: likes);
});

final deletePostProvider = FutureProvider.family<void, String>((ref, postId) async {
  return ref.read(communityRepositoryProvider).deletePost(postId);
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