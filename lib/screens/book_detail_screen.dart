import 'package:flutter/material.dart';
import '../models/book.dart';
import '../screens/reader/classic_reader_screen.dart';
import '../theme/app_theme.dart';

class BookDetailScreen extends StatelessWidget {
  static const route = '/book';
  const BookDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final book = ModalRoute.of(context)!.settings.arguments as Book;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset(book.cover, fit: BoxFit.cover)),
          Positioned.fill(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, AppTheme.backgroundColor],
                  stops: const [0.3, 0.75],
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              decoration: const BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, AppTheme.backgroundColor],
                ),
              ),
              child: _Info(book: book),
            ),
          ),
        ],
      ),
    );
  }
}

class _Info extends StatelessWidget {
  final Book book;
  const _Info({required this.book});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          book.title,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          book.author,
          style: const TextStyle(color: AppTheme.textSecondary),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: -4,
          children: book.tags.map((t) => Chip(label: Text(t))).toList(),
        ),
        const SizedBox(height: 12),
        Text(book.description),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accentColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ClassicReaderScreen(book: book),
                ),
              );
            },
            icon: const Icon(Icons.menu_book_outlined),
            label: const Text('Read a book'),
          ),
        ),
      ],
    );
  }
}
