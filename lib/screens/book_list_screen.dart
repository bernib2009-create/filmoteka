import 'package:flutter/material.dart';

import '../models/book.dart';
import '../widgets/book_tile.dart';
import 'book_form_screen.dart';

class BookListScreen extends StatefulWidget {
  const BookListScreen({super.key});

  @override
  State<BookListScreen> createState() => _BookListScreenState();
}

class _BookListScreenState extends State<BookListScreen> {
  final List<Book> _books = [
    Book(
      id: 1,
      title: 'Dina',
      year: 1965,
      type: BookType.fiction,
      genre: 'Znanstvena fantastika',
      rating: 9,
      read: false,
      favorite: false,
    ),
    Book(
      id: 2,
      title: 'Sapiens',
      year: 2011,
      type: BookType.nonFiction,
      genre: 'Povijest',
      rating: 8,
      read: true,
      favorite: true,
    ),
    Book(
      id: 3,
      title: 'Zločin i kazna',
      year: 1866,
      type: BookType.fiction,
      genre: 'Drama',
      rating: 9,
      read: false,
      favorite: false,
    ),
  ];

  String _query = '';

  Future<void> _openForm({Book? existing, int? index}) async {
    final result = await Navigator.push<Book>(
      context,
      MaterialPageRoute(
        builder: (context) => BookFormScreen(initialBook: existing),
      ),
    );
    if (result == null) return;

    setState(() {
      if (index != null) {
        _books[index] = result;
      } else {
        _books.add(result);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final found = _books
        .where(
          (book) => book.title.toLowerCase().contains(_query.toLowerCase()),
        )
        .toList();
    final readCount = _books.where((book) => book.read).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Knjižnica')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(),
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Traži',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _query = value;
                });
              },
            ),
          ),
          Text('Pročitano: $readCount / ${_books.length} | Pronađeno: ${found.length}'),
          Expanded(
            child: ListView(
              children: [
                for (final book in found)
                  Dismissible(
                    key: ValueKey(book.id),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      color: Colors.red,
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    onDismissed: (_) {
                      final originalIndex = _books.indexOf(book);
                      final removed = book;
                      setState(() {
                        _books.removeAt(originalIndex);
                      });
                      ScaffoldMessenger.of(context).clearSnackBars();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Obrisano: ${removed.title}'),
                          action: SnackBarAction(
                            label: 'Poništi',
                            onPressed: () {
                              setState(() {
                                _books.insert(originalIndex, removed);
                              });
                            },
                          ),
                        ),
                      );
                    },
                    child: BookTile(
                      book: book,
                      onReadChanged: (read) {
                        setState(() {
                          book.read = read;
                        });
                      },
                      onFavoriteToggled: () {
                        setState(() {
                          book.favorite = !book.favorite;
                        });
                      },
                      onLongPress: () {
                        final originalIndex = _books.indexOf(book);
                        _openForm(existing: book, index: originalIndex);
                      },
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}