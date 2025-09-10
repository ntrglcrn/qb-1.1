import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../services/import_service.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'My books',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () async {
              final file = await ImportService.pickAndCopyTxt();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      file == null
                          ? 'Import cancelled'
                          : 'Imported "${file.path.split("/").last}". EPUB coming next.',
                    ),
                  ),
                );
              }
            },
            icon: const Icon(Icons.add),
            label: const Text('Add a book (.txt for now)'),
          ),
          const SizedBox(height: 12),
          const _Hint(),
        ],
      ),
    );
  }
}

class _Hint extends StatelessWidget {
  const _Hint();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Text(
        'Here will be your imported books with progress & bookmarks.\n'
        'In this starter we focus on the core flow. EPUB parsing will be added in Step 2.',
      ),
    );
  }
}
