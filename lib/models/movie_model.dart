class MovieModel {
  final int id;
  final String title;
  final String posterPath;
  final String backdropPath;
  final double rating;
  final String description;
  final String releaseDate;

  MovieModel({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.backdropPath,
    required this.rating,
    required this.description,
    required this.releaseDate,
    //required String originalLanguage,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'],
      title: json['title'] ?? '',
      posterPath: json['poster_path'] ?? '',
      backdropPath: json['backdrop_path'] ?? '',
      rating: (json['vote_average'] ?? 0).toDouble(),
      description: json['overview'] ?? '',
      releaseDate: json['release_date'] ?? '',
      // originalLanguage: json['original_language'] ?? '',
    );
  }
}
