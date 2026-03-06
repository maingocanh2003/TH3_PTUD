class Movie {
  final int id;
  final String title;
  final String posterURL;
  final String overview;

  Movie({
    required this.id,
    required this.title,
    required this.posterURL,
    required this.overview,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? "No title",
      posterURL: json['posterURL'] ?? "https://via.placeholder.com/150",
      overview: json['overview'] ?? "No description",
    );
  }
}
