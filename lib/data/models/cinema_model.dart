class Cinema {
  final String id;
  final String name;
  final String distance;
  final int rating;

  Cinema({
    required this.id,
    required this.name,
    required this.distance,
    required this.rating,
  });

  factory Cinema.fromJson(Map<String, dynamic> json) {
    return Cinema(
      id: json['id'] as String,
      name: json['name'] as String,
      distance: json['distance'] as String,
      rating: json['rating'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'distance': distance,
      'rating': rating,
    };
  }
}