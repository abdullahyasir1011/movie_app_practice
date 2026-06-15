import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie_model.dart';

class MovieService {
  static const String token =
      'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIwODhkZTAzNzc0MzBjZmUyNzUyNTQ5Y2Y1N2VkMDlmNCIsIm5iZiI6MTc4MDk5MjQzOS45NCwic3ViIjoiNmEyN2M5Yjc3MjVlOGE2NTc4ZjQ4MzM2Iiwic2NvcGVzIjpbImFwaV9yZWFkIl0sInZlcnNpb24iOjF9.Bx1lEqv3_via2m4BrPwXpiCrzFfYd3jER-wX8ANnXlg';

  Future<List<MovieModel>> getTopRatedMovies() async {
    final response = await http.get(
      Uri.parse('https://api.themoviedb.org/3/movie/top_rated'),
      headers: {'Authorization': 'Bearer $token', 'accept': 'application/json'},
    );

    final json = jsonDecode(response.body);

    return (json['results'] as List)
        .map((e) => MovieModel.fromJson(e))
        .toList();
  }

  // Future<List<MovieModel>> searchMovies(String query) async {
  //   final response = await http.get(
  //     Uri.parse(
  //       'https://api.themoviedb.org/3/search/movie?query=$query&include_adult=false',
  //     ),
  //     headers: {'Authorization': 'Bearer $token', 'accept': 'application/json'},
  //   );
  //   print(response.body);
  //   final json = jsonDecode(response.body);

  //   return (json['results'] as List)
  //       .map((e) => MovieModel.fromJson(e))
  //       .toList();
  // }
  Future<List<MovieModel>> searchMovies(String query) async {
    if (query.trim().length < 2) {
      return [];
    }

    final response = await http.get(
      Uri.parse(
        'https://api.themoviedb.org/3/search/movie?query=${Uri.encodeComponent(query)}&include_adult=false',
      ),
      headers: {'Authorization': 'Bearer $token', 'accept': 'application/json'},
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to search movies');
    }

    final json = jsonDecode(response.body);

    final safeResults = (json['results'] as List).where((movie) {
      final isAdult = movie['adult'] == true;
      final isSoftcore = movie['softcore'] == true;

      return !isAdult && !isSoftcore;
    }).toList();

    return safeResults.map((e) => MovieModel.fromJson(e)).toList();
  }
}
