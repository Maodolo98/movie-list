import 'package:flutter/material.dart';
import '../models/movie.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;
  
  const MovieDetailScreen({Key? key, required this.movie}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster principal
            Hero(
              tag: 'movie-poster-${movie.imdbID}',
              child: Container(
                height: 300,
                width: double.infinity,
                child: Image.network(
                  movie.poster,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: Colors.grey[300],
                    child: Icon(Icons.movie, size: 80, color: Colors.grey[600]),
                  ),
                ),
              ),
            ),
            
            // Informations principales
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Titre et note
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          movie.title,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.star, color: Colors.white, size: 18),
                            SizedBox(width: 4),
                            Text(
                              '${movie.imdbRating}/10',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  
                  // Année, durée, catégorie
                  Row(
                    children: [
                      Text(movie.year, style: TextStyle(color: Colors.grey[700])),
                      SizedBox(width: 12),
                      Text('•', style: TextStyle(color: Colors.grey[700])),
                      SizedBox(width: 12),
                      Text(movie.runtime, style: TextStyle(color: Colors.grey[700])),
                    ],
                  ),
                  SizedBox(height: 12),
                  
                  // Genres sous forme de chips
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: movie.genre.split(',').map((genre) => 
                      Chip(
                        label: Text(genre.trim()),
                        backgroundColor: Colors.blue.withOpacity(0.1),
                        labelStyle: TextStyle(color: Colors.blue[800]),
                      )
                    ).toList(),
                  ),
                  SizedBox(height: 20),
                  
                  // Synopsis
                  Text(
                    'Synopsis',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    movie.plot,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                  SizedBox(height: 20),
                  
                  // Informations supplémentaires
                  _buildInfoSection('Réalisateur', movie.director),
                  _buildInfoSection('Acteurs', movie.actors.join(', ')),
                  _buildInfoSection('Date de sortie', movie.released),
                  _buildInfoSection('Classification', movie.rated),
                  _buildInfoSection('Langue', movie.language),
                  _buildInfoSection('Pays', movie.country),
                  _buildInfoSection('Récompenses', movie.awards),
                  
                  // Images supplémentaires
                  if (movie.images.isNotEmpty) ...[
                    SizedBox(height: 20),
                    Text(
                      'Galerie d\'images',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Container(
                      height: 150,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: movie.images.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(right: 12),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                movie.images[index],
                                width: 200,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  width: 200,
                                  color: Colors.grey[300],
                                  child: Icon(Icons.broken_image, color: Colors.grey[600]),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                  SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildInfoSection(String title, String content) {
    if (content.isEmpty) return SizedBox.shrink();
    
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey[800],
            ),
          ),
          SizedBox(height: 4),
          Text(
            content,
            style: TextStyle(
              fontSize: 15,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}