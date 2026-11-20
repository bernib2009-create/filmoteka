import 'package:flutter/material.dart';
import 'package:filmoteka/screens/movie_list_screen.dart';

void main() {
  runApp(const FilmotekaApp());
}

class FilmotekaApp extends StatelessWidget {
  const FilmotekaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Filmoteka',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const MovieListScreen(),
    );
  }
}
