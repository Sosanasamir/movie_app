class MovieModel {
  int id;
  String title;
  String posterPath;
  String overview;
  String releaseDate;
  double rating;

  MovieModel({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.overview,
    required this.rating,
    required this.releaseDate,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'],
    title: json['title'] ?? '',
    posterPath: json['poster_path'] ?? '', 
    overview: json['overview'] ?? '',
    rating: (json['vote_average'] ?? 0).toDouble(), 
    releaseDate: json['release_date'] ?? '',  
    );
  }
}
