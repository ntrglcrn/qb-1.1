
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qb_reader/screens/book_detail_screen.dart';
import 'package:qb_reader/screens/bookmarks_screen.dart';
import 'package:qb_reader/screens/library_screen.dart';
import 'package:qb_reader/screens/profile_screen.dart';
import 'package:qb_reader/services/library_service.dart';
import 'package:qb_reader/services/progress_service.dart';
import 'package:qb_reader/theme/app_theme.dart';
import 'package:qb_reader/widgets/bottom_nav.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LibraryService()..load()),
        ChangeNotifierProvider(create: (_) => ProgressService()..load()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'qb reader',
        theme: AppTheme.dark,
        home: const _Root(),
        routes: {
          BookDetailScreen.route: (_) => const BookDetailScreen(),
        },
      ),
    );
  }
}

class _Root extends StatefulWidget {
  const _Root();

  @override
  State<_Root> createState() => _RootState();
}

class _RootState extends State<_Root> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      const LibraryScreen(),
      const BookmarksScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: SafeArea(child: screens[_tab]),
      bottomNavigationBar: BottomNav(
        current: _tab,
        onTap: (i) => setState(() => _tab = i),
      ),
    );
  }
}
