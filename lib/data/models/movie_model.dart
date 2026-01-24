
class Movie {
  final String id;
  final String title;
  final String posterUrl;
  final String synopsis;
  final double rating;
  final List<String> genres;

  Movie({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.synopsis,
    required this.rating,
    required this.genres,
  });

  // Factories for JSON (Placeholder for future API)
  factory Movie.fromJson(Map<String, dynamic> json) {
    String posterUrl = json['poster_url'] ?? '';
    
    // Handle TMDB image paths (if it's just a path, prepend the base URL)
    if (posterUrl.isNotEmpty && !posterUrl.startsWith('http')) {
      posterUrl = 'https://image.tmdb.org/t/p/w500$posterUrl';
    }
    // Fallback to placeholder if no valid URL
    if (posterUrl.isEmpty || !posterUrl.startsWith('http')) {
      posterUrl = 'https://placehold.co/600x900/png?text=No+Image';
    }
    
    return Movie(
      id: json['id'] ?? '',
      title: json['title'] ?? 'Unknown',
      posterUrl: posterUrl,
      synopsis: json['synopsis'] ?? 'No synopsis available',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      genres: json['genres'] != null ? List<String>.from(json['genres']) : [],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'poster_url': posterUrl,
    'synopsis': synopsis,
    'rating': rating,
    'genres': genres,
  };
}
