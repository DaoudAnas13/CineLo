import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../shared/providers.dart';
import '../../shared/widgets/movie_card.dart';

class MovieListScreen extends ConsumerStatefulWidget {
  const MovieListScreen({super.key});

  @override
  ConsumerState<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends ConsumerState<MovieListScreen> {
  final _titleController = TextEditingController();
  final _posterUrlController = TextEditingController();
  final _synopsisController = TextEditingController();
  final _ratingController = TextEditingController();
  final _genresController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _posterUrlController.dispose();
    _synopsisController.dispose();
    _ratingController.dispose();
    _genresController.dispose();
    super.dispose();
  }

  void _showAddMovieDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add a Movie'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  hintText: 'Movie Title',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _posterUrlController,
                decoration: InputDecoration(
                  hintText: 'Poster URL',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _synopsisController,
                decoration: InputDecoration(
                  hintText: 'Synopsis',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _ratingController,
                decoration: InputDecoration(
                  hintText: 'Rating (0-10)',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _genresController,
                decoration: InputDecoration(
                  hintText: 'Genres (comma-separated)',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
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
            onPressed: () => _createMovie(context),
            child: const Text('Add Movie'),
          ),
        ],
      ),
    );
  }

  Future<void> _createMovie(BuildContext context) async {
    final title = _titleController.text.trim();
    final posterUrl = _posterUrlController.text.trim();
    final synopsis = _synopsisController.text.trim();
    final ratingText = _ratingController.text.trim();
    final genresText = _genresController.text.trim();

    if (title.isEmpty ||
        posterUrl.isEmpty ||
        synopsis.isEmpty ||
        ratingText.isEmpty ||
        genresText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    try {
      final rating = double.parse(ratingText);
      final genres = genresText.split(',').map((g) => g.trim()).toList();

      await ref.read(createMovieProvider({
        'title': title,
        'posterUrl': posterUrl,
        'synopsis': synopsis,
        'rating': rating,
        'genres': genres,
      }).future);

      if (mounted) {
        _titleController.clear();
        _posterUrlController.clear();
        _synopsisController.clear();
        _ratingController.clear();
        _genresController.clear();
        Navigator.pop(context);

        // Refresh the movies
        ref.refresh(nowPlayingMoviesProvider);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Movie added successfully!')),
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
    final moviesAsync = ref.watch(nowPlayingMoviesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Now Playing 🎬'),
        actions: [
          IconButton(onPressed: () => context.push('/quiz'), icon: const Icon(Icons.quiz)),
        ],
      ),
      body: moviesAsync.when(
        data: (movies) => GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.65,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: movies.length,
          itemBuilder: (context, index) {
            return MovieCard(
              movie: movies[index],
              onTap: () => context.push('/movies/details', extra: movies[index]),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddMovieDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}