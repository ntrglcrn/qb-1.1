import 'package:flutter/material.dart';

// Подправь импорты под свой проект:
import 'services/user_book_service.dart';
import 'services/import_service.dart';
import 'models/book.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Важно: инициализируем стор перед запуском UI
  await UserBookService.initialize();
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Library',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF143BFF),
        brightness: Brightness.dark,
      ),
      home: const LibraryHome(),
    );
  }
}

class LibraryHome extends StatefulWidget {
  const LibraryHome({super.key});
  @override
  State<LibraryHome> createState() => _LibraryHomeState();
}

class _LibraryHomeState extends State<LibraryHome> {
  late Future<List<UserBook>> _booksFuture;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  void _reload() {
    _booksFuture = UserBookService.getAllUserBooks();
  }

  Future<void> _onAddBook() async {
    final added = await ImportService.importBook();
    if (!mounted) return;
    if (added != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Added: ${added.title}')),
      );
      setState(_reload);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Library'),
        actions: [
          IconButton(
            tooltip: 'Add a book',
            onPressed: _onAddBook,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: FutureBuilder<List<UserBook>>(
        future: _booksFuture,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final items = snap.data ?? const <UserBook>[];
          if (items.isEmpty) {
            return _EmptyState(onAdd: _onAddBook);
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, i) {
              final b = items[i];
              return _BookTile(book: b);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _onAddBook,
        label: const Text('Add a book'),
        icon: const Icon(Icons.upload_file),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onAdd;
  const _EmptyState({required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.menu_book_outlined, size: 64),
            const SizedBox(height: 16),
            const Text(
              'No books yet',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              'Import EPUB/TXT/MD to start reading.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: const Text('Add a book'),
            ),
          ],
        ),
      ),
    );
    }
}

class _BookTile extends StatelessWidget {
  final UserBook book;
  const _BookTile({required this.book});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      leading: const Icon(Icons.book_outlined),
      title: Text(book.title),
      subtitle: Text(
        (book.author?.isNotEmpty ?? false) ? book.author! : 'Unknown author',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        // TODO: открыть экран чтения
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Open: ${book.title}')),
        );
      },
    );
  }
}
