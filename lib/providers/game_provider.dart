import 'package:flutter/material.dart';
import '../models/game_model.dart';
import '../services/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class GameProvider with ChangeNotifier {
  List<Game> _games = [];
  List<Map<String, dynamic>> _genres = [];
  bool isLoading = false;
  bool isLoadingGenres = false;
  String error = "";
  String? selectedGenre;

  List<Game> get games => _games;
  List<Map<String, dynamic>> get genres => _genres;

  Future<void> fetchGames(String query) async {
    isLoading = true;
    notifyListeners();

    try {
      final data = await ApiService().fetchGames(query);

      _games = data.map((e) => Game.fromJson(e)).toList();

      // CACHE SAVE
      final prefs = await SharedPreferences.getInstance();
      prefs.setString('cache', jsonEncode(data));

      error = "";
    } catch (e) {
      error = "⚠️ Tidak ada internet / API gagal";

      // LOAD CACHE
      final prefs = await SharedPreferences.getInstance();
      final cache = prefs.getString('cache');

      if (cache != null) {
        final data = jsonDecode(cache);
        _games = data.map<Game>((e) => Game.fromJson(e)).toList();
      }
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> fetchGenres() async {
    isLoadingGenres = true;
    notifyListeners();

    try {
      final data = await ApiService().fetchGenres();
      _genres = List<Map<String, dynamic>>.from(data);
    } catch (e) {
      error = "Gagal memuat kategori";
    }

    isLoadingGenres = false;
    notifyListeners();
  }

  Future<void> fetchGamesByGenre(String genreId) async {
    selectedGenre = genreId;
    isLoading = true;
    notifyListeners();

    try {
      final data = await ApiService().fetchGamesByGenre(genreId);
      _games = data.map((e) => Game.fromJson(e)).toList();
      error = "";
    } catch (e) {
      error = "Gagal memuat games untuk kategori ini";
    }

    isLoading = false;
    notifyListeners();
  }

  void clearGenreFilter() {
    selectedGenre = null;
    notifyListeners();
  }
}
