class Ticket {
  final String id;
  final String movieTitle;
  final String cinemaName;
  final DateTime showtime;
  final String seatNumber;
  final String qrCode;

  Ticket({
    required this.id,
    required this.movieTitle,
    required this.cinemaName,
    required this.showtime,
    required this.seatNumber,
    required this.qrCode,
  });

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      id: json['id'] as String,
      movieTitle: json['movie_title'] as String,
      cinemaName: json['cinema_name'] as String,
      showtime: DateTime.parse(json['showtime'] as String),
      seatNumber: json['seat_number'] as String,
      qrCode: json['qr_code'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'movie_title': movieTitle,
      'cinema_name': cinemaName,
      'showtime': showtime.toIso8601String(),
      'seat_number': seatNumber,
      'qr_code': qrCode,
    };
  }
}