import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/movie.dart';




class MovieService {
Future<List<Movie>> loadMovies() async {
  try {
    // Chargement du fichier JSON
    print("Tentative de chargement du fichier JSON...");
    final String response = await rootBundle.loadString('assets/movies.json');
    print("Fichier JSON chargé avec succès, longueur: ${response.length}");
    
    final data = await json.decode(response);
    print("JSON décodé avec succès, nombre d'éléments: ${data.length}");
    
    // Conversion en liste de films
    List<Movie> movies = [];
    for (var item in data) {
      try {
        movies.add(Movie.fromJson(item));
      } catch (e) {
        print("Erreur lors de la conversion d'un film: $e");
        print("Données problématiques: $item");
      }
    }
    
    print("Nombre de films convertis: ${movies.length}");
    
    // Tri par note IMDB en ordre décroissant
    movies.sort((a, b) {
      // Gérer le cas où imdbRating est "N/A"
      double ratingA = double.tryParse(a.imdbRating) ?? 0.0;
      double ratingB = double.tryParse(b.imdbRating) ?? 0.0;
      return ratingB.compareTo(ratingA);
    });
    
    return movies;
  } catch (e) {
    print("Erreur dans loadMovies: $e");
    throw e;
  }
}
  
  List<Movie> searchMovies(List<Movie> movies, String query) {
    if (query.isEmpty) return movies;
    
    // Recherche case-insensitive (comme SQL ILIKE)
    return movies.where((movie) => 
      movie.title.toLowerCase().contains(query.toLowerCase())).toList();
  }
}


