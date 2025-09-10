import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/book.dart';
import '../../services/progress_service.dart';
import 'quick_reader_screen.dart';

class ClassicReaderScreen extends StatefulWidget {
  final Book book;
  const ClassicReaderScreen({super.key, required this.book});

  @override
  State<ClassicReaderScreen> createState() => _ClassicReaderScreenState();
}

class _ClassicReaderScreenState extends State<ClassicReaderScreen> {
  final controller = ScrollController();
  double totalHeight = 1;

  Future<String> _loadText() async {
    if (widget.book.source == 'asset') {
      return await DefaultAssetBundle.of(context).loadString(widget.book.path);
    } else {
      return await File(widget.book.path).readAsString();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressService>();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.book.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.flash_on),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => QuickReaderScreen(book: widget.book),
                ),
              );
            },
            tooltip: 'Quick mode',
          ),
        ],
      ),
      body: FutureBuilder<String>(
        future: _loadText(),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final text = snap.data!;
          return NotificationListener<ScrollNotification>(
            onNotification: (n) {
              if (n.metrics.maxScrollExtent > 0) {
                final p = (n.metrics.pixels / n.metrics.maxScrollExtent).clamp(
                  0.0,
                  1.0,
                );
                progress.set(widget.book.id, p);
              }
              return false;
            },
            child: ListView(
              controller: controller,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
              children: [
                Text(
                  widget.book.title,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(text, style: const TextStyle(height: 1.5, fontSize: 16)),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: progress.get(widget.book.id),
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              const SizedBox(width: 12),
              Text('${(progress.get(widget.book.id) * 100).round()}%'),
            ],
          ),
        ),
      ),
    );
  }
}
