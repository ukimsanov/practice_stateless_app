import 'package:flutter/material.dart';
import '../models/marvel_movie.dart';
import '../widgets/movie_card.dart';
import '../screens/movie_detail_screen.dart';

class FavoritesTab extends StatelessWidget {
  final List<MarvelMovie> favoriteMovies;
  final Function(MarvelMovie) onFavoriteToggle;

  const FavoritesTab({
    super.key,
    required this.favoriteMovies,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    if (favoriteMovies.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.favorite_border,
                size: 64,
                color: Colors.red[300],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'No Favorites Yet',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey[300],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the heart icon on movies to add them here',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[500],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {
                // Switch to Movies tab (you'd implement this with a tab controller)
              },
              icon: const Icon(Icons.movie),
              label: const Text('Browse Movies'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[400],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(Icons.favorite, color: Colors.red[400], size: 28),
              const SizedBox(width: 12),
              Text(
                'My Favorites',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.red[400],
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.red[400]?.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  '${favoriteMovies.length} ${favoriteMovies.length == 1 ? 'movie' : 'movies'}',
                  style: TextStyle(
                    color: Colors.red[400],
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        // Favorites List
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            itemCount: favoriteMovies.length,
            itemBuilder: (context, index) {
              final movie = favoriteMovies[index];
              return Hero(
                tag: 'movie_${movie.title}_favorites',
                child: MovieCard(
                  movie: movie,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MovieDetailScreen(
                          movie: movie,
                          onFavoriteToggle: onFavoriteToggle,
                        ),
                      ),
                    );
                  },
                  onFavoriteToggle: () => onFavoriteToggle(movie),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}