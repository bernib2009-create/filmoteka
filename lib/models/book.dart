enum BookType { fiction, nonFiction }

class Book {
  Book({
    required this.id,
    required this.title,
    required this.year,
    required this.type,
    required this.genre,
    required this.rating,
    required this.read,
    required this.favorite,
  });

  final int id;
  final String title;
  final int year;
  final BookType type;
  final String genre;
  final double rating;

  bool read;
  bool favorite;
}