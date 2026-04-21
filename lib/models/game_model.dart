class Game {
  final String name;
  final String image;
  final double rating;
  final List<String> genres;

  Game({
    required this.name,
    required this.image,
    required this.rating,
    required this.genres,
  });

  factory Game.fromJson(Map<String, dynamic> json) {
    List<String> genreList = [];
    if (json['genres'] != null && json['genres'] is List) {
      genreList = (json['genres'] as List)
          .map((g) => g['name'].toString())
          .toList();
    }

    return Game(
      name: json['name'] ?? '',
      image: json['background_image'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      genres: genreList,
    );
  }
}
