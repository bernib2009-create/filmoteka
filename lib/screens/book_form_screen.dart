import 'package:flutter/material.dart';
import '../models/book.dart';

class BookFormScreen extends StatefulWidget {
  const BookFormScreen({super.key, this.initialBook});

  final Book? initialBook;

  @override
  State<BookFormScreen> createState() => _BookFormScreenState();
}

class _BookFormScreenState extends State<BookFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _yearController = TextEditingController();

  final _yearFocus = FocusNode();

  final _genres = [
    'Povijest',
    'Fantastika',
    'Drama',
    'Krimi',
    'Znanstvena fantastika',
  ];

  BookType _type = BookType.fiction;
  String _genre = 'Drama';
  double _rating = 5;
  bool _read = false;
  bool _favorite = false;

  @override
  void initState() {
    super.initState();
    final book = widget.initialBook;
    if (book != null) {
      _titleController.text = book.title;
      _yearController.text = book.year.toString();
      _type = book.type;
      _genre = _genres.contains(book.genre) ? book.genre : 'Drama';
      _rating = book.rating.clamp(1, 10);
      _read = book.read;
      _favorite = book.favorite;
    }
    _titleController.addListener(_refresh);
  }

  void _refresh() => setState(() {});

  @override
  void dispose() {
    _titleController.removeListener(_refresh);
    _yearFocus.dispose();
    _titleController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  void _clear() {
    _titleController.clear();
    _yearController.clear();
    setState(() {
      _type = BookType.fiction;
      _genre = 'Drama';
      _rating = 5;
      _read = false;
      _favorite = false;
    });
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final year = int.parse(_yearController.text.trim());
    final result = Book(
      id: widget.initialBook?.id ?? DateTime.now().millisecondsSinceEpoch,
      title: _titleController.text.trim(),
      year: year,
      type: _type,
      genre: _genre,
      rating: _rating,
      read: _read,
      favorite: _favorite,
    );
    Navigator.pop(context, result);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialBook != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Uredi knjigu' : 'Nova knjiga')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Naslov',
                border: OutlineInputBorder(),
              ),
              textInputAction: TextInputAction.next,
              onFieldSubmitted: (_) => _yearFocus.requestFocus(),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Unesite naslov knjige';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              focusNode: _yearFocus,
              controller: _yearController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Godina izdanja',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Unesite godinu izdanja';
                }
                final parsed = int.tryParse(value.trim());
                if (parsed == null) {
                  return 'Godina mora biti cijeli broj';
                }
                if (parsed < 1450 || parsed > 2026) {
                  return 'Godina mora biti između 1450 i 2026';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            RadioGroup<BookType>(
              groupValue: _type,
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _type = value;
                  });
                }
              },
              child: const Column(
                children: [
                  RadioListTile(
                    value: BookType.fiction,
                    title: Text('Književnost'),
                  ),
                  RadioListTile(
                    value: BookType.nonFiction,
                    title: Text('Stručno'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            const Text('Žanr'),
            DropdownButton<String>(
              value: _genre,
              items: _genres
                  .map(
                    (genre) =>
                        DropdownMenuItem(value: genre, child: Text(genre)),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  if (value != null) {
                    _genre = value;
                  }
                });
              },
            ),
            const SizedBox(height: 12),
            Text('Ocjena: ${_rating.round()}'),
            Slider(
              value: _rating,
              min: 1,
              max: 10,
              divisions: 9,
              label: '${_rating.round()}',
              onChanged: (value) {
                setState(() {
                  _rating = value;
                });
              },
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              title: const Text('Pročitano'),
              value: _read,
              onChanged: (value) {
                setState(() {
                  _read = value ?? false;
                });
              },
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              title: const Text('Favorit'),
              value: _favorite,
              onChanged: (value) {
                setState(() {
                  _favorite = value;
                });
              },
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton.icon(
                  onPressed: _clear,
                  icon: const Icon(Icons.clear),
                  label: const Text('Očistiti'),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: _titleController.text.trim().isEmpty ? null : _save,
                  child: const Text('Spremi'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}