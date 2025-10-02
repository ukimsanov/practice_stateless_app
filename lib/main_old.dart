import 'package:flutter/material.dart';

// Custom class to represent a Marvel movie
class MarvelMovie {
  final String title;
  final int year;
  final String description;
  final String director;
  final String imagePath;
  final double rating;

  // Constructor - this is how we create a new MarvelMovie object
  MarvelMovie({
    required this.title,
    required this.year,
    required this.description,
    required this.director,
    required this.imagePath,
    required this.rating,
  });
}

final List<MarvelMovie> favoriteMarvelMovies = [
  MarvelMovie(
    title: 'Iron Man',
    year: 2008,
    description:
        'After being held captive in an Afghan cave, billionaire engineer Tony Stark creates a unique weaponized suit of armor to fight evil.',
    director: 'Jon Favreau',
    imagePath: 'assets/images/iron_man.jpeg',
    rating: 8.5,
  ),
  MarvelMovie(
    title: 'The Avengers',
    year: 2012,
    description:
        'Earth\'s mightiest heroes must come together and learn to fight as a team if they are to stop the mischievous Loki and his alien army from enslaving humanity.',
    director: 'Joss Whedon',
    imagePath: 'assets/images/avengers.jpeg',
    rating: 9.0,
  ),
  MarvelMovie(
    title: 'Black Panther',
    year: 2018,
    description:
        'T\'Challa, heir to the hidden but advanced kingdom of Wakanda, must step forward to lead his people into a new future and must confront a challenger from his country\'s past.',
    director: 'Ryan Coogler',
    imagePath: 'assets/images/black_panther.jpeg',
    rating: 8.8,
  ),
  MarvelMovie(
    title: 'Spider-Man: No Way Home',
    year: 2021,
    description:
        'With Spider-Man\'s identity now revealed, Peter asks Doctor Strange for help. When a spell goes wrong, dangerous foes from other worlds start to appear, forcing Peter to discover what it truly means to be Spider-Man.',
    director: 'Jon Watts',
    imagePath: 'assets/images/spider_man_no_way_home.jpeg',
    rating: 8.7,
  ),
  MarvelMovie(
    title: 'X-Men Origins: Wolverine',
    year: 2009,
    description:
        'The story of Wolverine, a mutant with accelerated healing powers, as he embarks on a journey of self-discovery and revenge.',
    director: 'Gavin Hood',
    imagePath: 'assets/images/x_men_origins_wolverine.jpeg',
    rating: 7.0,
  ),
  MarvelMovie(
    title: 'Spider-Man: Across the Spider-Verse',
    year: 2018,
    description:
        'Teenager Miles Morales becomes the Spider-Man of his reality, crossing paths with five counterparts from other dimensions to stop a threat for all realities.',
    director: 'Bob Persichetti, Peter Ramsey, Rodney Rothman',
    imagePath: 'assets/images/spider_man_across_the_spider_verse.jpeg',
    rating: 8.4,
  ),
];

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Color(0xFF121212), // Dark elegant background
        appBar: AppBar(
          title: Text(
            'Ular\'s Favorite Marvel Movies',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Color(0xFF1F1F1F), // Slightly lighter dark
          centerTitle: true,
          elevation: 0, // Flat, modern look
        ),
        body: Column(
          children: [
            // Personal Introduction Card
            Container(
              margin: EdgeInsets.all(16),
              child: Card(
                color: Color(0xFF2D2D2D), // Slightly different from movie cards
                elevation: 12, // Higher elevation to stand out
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Row(
                    children: [
                      // Your photo (circular)
                      CircleAvatar(
                        radius: 40,
                        backgroundImage: AssetImage(
                          'assets/images/ular_photo.jpg',
                        ),
                        backgroundColor: Colors
                            .grey[800], // Fallback color if image doesn't load
                      ),
                      SizedBox(width: 20),
                      // Your info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Ular',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Computer Science Major',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[300],
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Age: 20',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[400],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // Movies List (scrollable)
            Expanded(
              child: ListView.builder(
                itemCount: favoriteMarvelMovies.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: EdgeInsets.all(8),
                    elevation: 8, // Higher elevation for dark theme
                    color: Color(0xFF1E1E1E), // Dark card color
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        12,
                      ), // More rounded corners
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.all(
                        10,
                      ), // Extra padding inside the card
                      leading: Container(
                        width: 60,
                        height: 80,
                        child: ClipRRect(
                          // This rounds the image corners
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            favoriteMarvelMovies[index].imagePath,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      title: Text(
                        favoriteMarvelMovies[index].title,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white, // White text for dark theme
                        ),
                      ),
                      subtitle: Text(
                        '${favoriteMarvelMovies[index].year} • ${favoriteMarvelMovies[index].director}',
                        style: TextStyle(
                          color: Colors.grey[400],
                        ), // Lighter gray for dark theme
                      ),
                      trailing: Row(
                        mainAxisSize:
                            MainAxisSize.min, // Important for trailing Row
                        children: [
                          Text(
                            '${favoriteMarvelMovies[index].rating}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white, // White text for rating
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(Icons.star, color: Colors.amber),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
