import 'package:flutter/material.dart';

import '../models/book.dart';

class BookTile extends StatelessWidget {
  const BookTile({
    super.key,
    required this.book,
    required this.onReadChanged,
    required this.onFavoriteToggled,
    required this.onLongPress,
  });

  final Book book;
  final ValueChanged<bool> onReadChanged;
  final VoidCallback onFavoriteToggled;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: onFavoriteToggled,
      onLongPress: onLongPress,
      child: Row(
        children: [
          Checkbox(
            value: book.read,
            onChanged: (value) => onReadChanged(value ?? false),
          ),
          Expanded(
            child: ListTile(
              title: Text(book.title),
              subtitle: Text(
                '${book.type == BookType.fiction ? 'Književnost' : 'Stručno'}. '
                '${book.year}, ${book.genre}, ocjena ${book.rating.round()}',
              ),
              trailing: Icon(
                book.favorite ? Icons.favorite : Icons.favorite_border,
                color: Colors.red,
              ),
            ),
          ),
        ],
      ),
    );
  }
}