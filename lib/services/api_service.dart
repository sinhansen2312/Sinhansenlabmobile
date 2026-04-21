import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl =
      "https://api.rawg.io/api/games?key=2563c8e1818c45d1aa2d36aff01ee4f8";

  Future<List<dynamic>> fetchGames(String query) async {
    final url = query.isEmpty ? baseUrl : "$baseUrl&search=$query";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return jsonDecode(response.body)['results'];
    } else {
      throw Exception("Failed to load games");
    }
  }

  Future<List<dynamic>> fetchGamesByGenre(String genre) async {
    final url =
        "https://api.rawg.io/api/games?key=2563c8e1818c45d1aa2d36aff01ee4f8&genres=$genre";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return jsonDecode(response.body)['results'];
    } else {
      throw Exception("Failed to load games");
    }
  }

  Future<List<dynamic>> fetchGenres() async {
    final url =
        "https://api.rawg.io/api/genres?key=2563c8e1818c45d1aa2d36aff01ee4f8";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return jsonDecode(response.body)['results'];
    } else {
      throw Exception("Failed to load genres");
    }
  }
}
