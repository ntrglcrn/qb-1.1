
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qb_reader/models/book.dart';
import 'package:qb_reader/screens/book_detail_screen.dart';
import 'package:qb_reader/services/library_service.dart';
import 'package:qb_reader/services/progress_service.dart';
import 'package:qb_reader/theme/app_theme.dart';
import 'package:qb_reader/widgets/book_card.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lib = context.watch<LibraryService>();
    final progress = context.watch<ProgressService>();

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text('Library', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 280,
            child: PageView.builder(
              controller: PageController(viewportFraction: 0.55),
              itemCount: lib.all.length,
              itemBuilder: (context, i) {
                final b = lib.all[i];
                return BookCard(
                  book: b,
                  onTap: () => Navigator.pushNamed(context, BookDetailScreen.route, arguments: b),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text('Continue reading', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          ),
          SizedBox(
            height: 110,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: lib.all.map((b) {
                final p = progress.get(b.id);
                return _ContinueTile(book: b, progress: p);
              }).toList(),
            ),
          )
        ],
      ),
    );
  }
}

class _ContinueTile extends StatelessWidget {
  final Book book;
  final double progress;
  const _ContinueTile({required this.book, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(book.cover, width: 50, height: 70, fit: BoxFit.cover),
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(book.title, maxLines: 3, overflow: TextOverflow.ellipsis)),
              ],
            ),
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(value: progress, minHeight: 6, borderRadius: BorderRadius.circular(6)),
        ],
      ),
    );
  }
}
