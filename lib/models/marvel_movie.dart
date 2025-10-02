class MarvelMovie {
  final String title;
  final int year;
  final String description;
  final String director;
  final String imagePath;
  final double rating;
  bool isFavorite;

  MarvelMovie({
    required this.title,
    required this.year,
    required this.description,
    required this.director,
    required this.imagePath,
    required this.rating,
    this.isFavorite = false,
  });

  // Method to toggle favorite status
  void toggleFavorite() {
    isFavorite = !isFavorite;
  }

  // Create a copy with updated favorite status
  MarvelMovie copyWith({bool? isFavorite}) {
    return MarvelMovie(
      title: title,
      year: year,
      description: description,
      director: director,
      imagePath: imagePath,
      rating: rating,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}