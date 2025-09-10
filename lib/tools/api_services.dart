import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:movie_app/tools/movie_model.dart';

class ApiServices {
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String apiKey = '90dfe3e4eeca7436f7a3178c80758994';
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';

  Future<List<MovieModel>> getPopularMovies({int page = 3}) async {
    final response = await http.get(
      Uri.parse(
        '$baseUrl/discover/movie?api_key=$apiKey&with_genres=16&sort_by=popularity.desc&page=$page',
      ),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['results'];
      return results
          .map((json) => MovieModel.fromJson(json))
          .toList()
          .cast<MovieModel>();
    } else {
      throw Exception(
        'Failed to load movies. Status code: ${response.statusCode}',
      );
    }
  }

  Future<String?> getMovieTrailer(int movieId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/movie/$movieId/videos?api_key=$apiKey'),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['results'];
      final trailer = results.firstWhere(
        (video) => video['site'] == 'YouTube' && video['type'] == 'Trailer',
        orElse: () => {},
      );
      if (trailer.isNotEmpty) {
        return 'https://www.youtube.com/watch?v=${trailer['key']}';
      }
    }
    return null;
  }

  Future<List<MovieModel>> searchMovie(String query) async {
    final uri = Uri.parse(
      '$baseUrl/search/movie',
    ).replace(queryParameters: {'api_key': apiKey, 'query': query});

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['results'];
      return results
          .map((json) => MovieModel.fromJson(json))
          .toList()
          .cast<MovieModel>();
    } else {
      throw Exception(
        'Failed to search movie. Status code: ${response.statusCode}',
      );
    }
  }
}
