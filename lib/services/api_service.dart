import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class ApiService {
  static const String url =
      "https://api.sampleapis.com/movies/animation";
  static Future<List<Movie>> fetchMovies() async {
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        List data = json.decode(response.body);

        return data.map((movie) => Movie.fromJson(movie)).toList();
      } else {
        throw Exception("Failed to load movies");
      }
    } catch (e) {
      throw Exception("Network Error");
    }
  }
}
