import 'package:flutter/material.dart';
import 'package:knjiznica/screens/book_list_screen.dart';

void main() {
  runApp(const KnjiznicaApp());
}

class KnjiznicaApp extends StatelessWidget {
  const KnjiznicaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Knjižnica',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const BookListScreen(),
    );
  }
}