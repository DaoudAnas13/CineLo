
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
    return Movie(
      id: json['id'],
      title: json['title'],
      posterUrl: json['poster_url'],
      synopsis: json['synopsis'],
      rating: json['rating'],
      genres: List<String>.from(json['genres']),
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
