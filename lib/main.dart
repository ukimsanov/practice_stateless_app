import 'package:flutter/material.dart';
import 'models/marvel_movie.dart';
import 'data/movie_data.dart';
import 'screens/about_me_tab.dart';
import 'screens/movies_tab.dart';
import 'screens/favorites_tab.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ular\'s Marvel Collection',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF121212),
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  List<MarvelMovie> movies = [];
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    // Copy the data so we can modify favorite status
    movies = favoriteMarvelMovies.map((movie) => MarvelMovie(
      title: movie.title,
      year: movie.year,
      description: movie.description,
      director: movie.director,
      imagePath: movie.imagePath,
      rating: movie.rating,
      isFavorite: movie.isFavorite,
    )).toList();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleFavorite(MarvelMovie movie) {
    setState(() {
      final index = movies.indexWhere((m) => m.title == movie.title);
      if (index != -1) {
        movies[index].toggleFavorite();
      }
    });
    
    // Show snackbar feedback
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          movie.isFavorite 
            ? '❤️ ${movie.title} added to favorites!'
            : '💔 ${movie.title} removed from favorites',
        ),
        backgroundColor: movie.isFavorite ? Colors.red[600] : Colors.grey[700],
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  List<MarvelMovie> get favoriteMovies {
    return movies.where((movie) => movie.isFavorite).toList();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      AboutMeTab(),
      MoviesTab(
        movies: movies,
        onFavoriteToggle: _toggleFavorite,
      ),
      FavoritesTab(
        favoriteMovies: favoriteMovies,
        onFavoriteToggle: _toggleFavorite,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Ular\'s Marvel Collection',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF1F1F1F),
        elevation: 0,
        centerTitle: true,
      ),
      backgroundColor: const Color(0xFF121212),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: const Color(0xFF1F1F1F),
        selectedItemColor: Colors.blue[400],
        unselectedItemColor: Colors.grey[400],
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'About Me',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.movie),
            label: 'Movies',
          ),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                const Icon(Icons.favorite),
                if (favoriteMovies.isNotEmpty)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        '${favoriteMovies.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
            label: 'Favorites',
          ),
        ],
      ),
      // Floating Action Button for theme toggle (future enhancement)
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add some cool action like adding a new movie or refreshing
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('🎬 Welcome to my Marvel collection!'),
              backgroundColor: Colors.blue,
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
        backgroundColor: Colors.blue[400],
        child: const Icon(Icons.stars, color: Colors.white),
      ),
    );
  }
}