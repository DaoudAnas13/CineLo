import '../models/movie_model.dart';

class MockData {
  static final List<Movie> movies = [
    Movie(
      id: '1',
      title: 'Dune: Part Two',
      posterUrl: 'https://placehold.co/600x900/png?text=Dune+2',
      synopsis: 'Paul Atreides unites with Chani and the Fremen while on a warpath of revenge.',
      rating: 4.8,
      genres: ['Sci-Fi', 'Adventure'],
    ),
    Movie(
      id: '2',
      title: 'Kung Fu Panda 4',
      posterUrl: 'https://placehold.co/600x900/png?text=Panda+4',
      synopsis: 'Po must train a new warrior when he\'s chosen to become the spiritual leader.',
      rating: 4.5,
      genres: ['Animation', 'Comedy'],
    ),
    Movie(
      id: '3',
      title: 'Civil War',
      posterUrl: 'https://placehold.co/600x900/png?text=Civil+War',
      synopsis: 'A journey across a dystopian future America.',
      rating: 4.2,
      genres: ['Action', 'Thriller'],
    ),
  ];

  static final List<Map<String, dynamic>> cinemas = [
    {'id': 'c1', 'name': 'CinéLo Downtown', 'distance': '1.2 km', 'rating': 4.5},
    {'id': 'c2', 'name': 'CinéLo Mall', 'distance': '3.5 km', 'rating': 4.7},
  ];

  static final List<Map<String, dynamic>> communityPosts = [
    {'username': 'Alice', 'content': 'Just watched Dune 2! Mind blown. 🤯', 'likes': 24},
    {'username': 'Bob', 'content': 'Is the new Marvel movie worth it?', 'likes': 5},
  ];

  static final List<Map<String, dynamic>> products = [
    {'id': 'p1', 'name': 'Popcorn Large', 'price': 5.0, 'image': '🍿'},
    {'id': 'p2', 'name': 'Soda Medium', 'price': 3.5, 'image': '🥤'},
  ];
  
  static final List<Map<String, dynamic>> quizQuestions = [
    {
      'question': 'Who directed "Inception"?',
      'options': ['Spielberg', 'Nolan', 'Tarantino', 'Scorsese'],
      'answer': 1 // Index of correct answer
    },
    {
      'question': 'Which movie won Best Picture in 2024?',
      'options': ['Oppenheimer', 'Barbie', 'Killers of the Flower Moon', 'Poor Things'],
      'answer': 0
    }
  ];
}