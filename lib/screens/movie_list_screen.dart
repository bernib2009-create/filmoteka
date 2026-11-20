import 'package:flutter/material.dart';

import 'movie_form_screen.dart';
import '../models/movie.dart';
import '../widgets/movie_tile.dart';

class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  // final _titles = ['Interstellar', 'Shrek', 'Breaking Bad'];

  final List<Movie> _movies =[
    Movie(id: 1, 
    title: 'Interstellar', 
    year: 2014, 
    type: MovieType.film, 
    genre: 'Znanstvena fantastika', 
    rating: 9, 
    watched: false, 
    favorite: false),

    Movie(id: 2, 
    title: 'Shrek', 
    year: 2001, 
    type: MovieType.film, 
    genre: 'Animirani', 
    rating: 8, 
    watched: true, 
    favorite: true),

    Movie(id: 3, 
    title: 'Breaking Bad', 
    year: 2008, 
    type: MovieType.series, 
    genre: '', 
    rating: 9, 
    watched: false, 
    favorite: false)
  ]
  };
  // NASTAVLJAMO

  String _query = '';

  void _openForm() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MovieFormScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final found = _titles
        .where((title) => title.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Filmoteka')),
      floatingActionButton: FloatingActionButton(
        onPressed: _openForm,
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
          Text('Pronađeno: ${found.length}'),
          Expanded(
            child: ListView(
              children: [
                for (final title in found) ListTile(title: Text(title),)
              ],
          ))
        ],
      ),
    );
  }
}
