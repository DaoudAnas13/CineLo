class Post {
  final String username;
  final String content;
  final int likes;

  Post({
    required this.username,
    required this.content,
    required this.likes,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      username: json['username'] as String,
      content: json['content'] as String,
      likes: json['likes'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'content': content,
      'likes': likes,
    };
  }
}