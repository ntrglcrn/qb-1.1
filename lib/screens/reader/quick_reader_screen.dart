import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/book.dart';
import '../../services/progress_service.dart';

class QuickReaderScreen extends StatefulWidget {
  final Book book;
  const QuickReaderScreen({super.key, required this.book});

  @override
  State<QuickReaderScreen> createState() => _QuickReaderScreenState();
}

class _QuickReaderScreenState extends State<QuickReaderScreen> {
  late List<String> words;
  int index = 0;
  double wpm = 300;
  double fontSize = 28;
  Timer? timer;

  Future<String> _loadText() async {
    if (widget.book.source == 'asset') {
      return await DefaultAssetBundle.of(context).loadString(widget.book.path);
    } else {
      return await File(widget.book.path).readAsString();
    }
  }

  void _play() {
    _cancel();
    final intervalMs = (60000 / wpm).round();
    timer = Timer.periodic(Duration(milliseconds: intervalMs), (_) {
      if (index < words.length - 1) {
        setState(() => index++);
      } else {
        _cancel();
      }
    });
  }

  void _cancel() {
    timer?.cancel();
    timer = null;
  }

  @override
  void dispose() {
    _cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressService>();

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.book.title} • Quick'),
        actions: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.menu_book_outlined),
            tooltip: 'Back to classic',
          ),
        ],
      ),
      body: FutureBuilder<String>(
        future: _loadText(),
        builder: (context, snap) {
          if (!snap.hasData)
            return const Center(child: CircularProgressIndicator());
          words = snap.data!
              .split(RegExp(r'\s+'))
              .where((w) => w.trim().isNotEmpty)
              .toList();
          final p = words.isEmpty ? 0.0 : index / words.length;
          progress.set(widget.book.id, p);

          return Column(
            children: [
              const SizedBox(height: 24),
              Expanded(
                child: Center(
                  child: Text(
                    index < words.length ? words[index] : '—',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: fontSize, height: 1.3),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => setState(
                        () => index = (index - 1).clamp(0, words.length - 1),
                      ),
                      icon: const Icon(Icons.replay_10),
                    ),
                    IconButton(
                      onPressed: () {
                        if (timer == null)
                          _play();
                        else
                          _cancel();
                        setState(() {});
                      },
                      icon: Icon(
                        timer == null ? Icons.play_arrow : Icons.pause,
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(
                        () => index = (index + 1).clamp(0, words.length - 1),
                      ),
                      icon: const Icon(Icons.forward_10),
                    ),
                    const Spacer(),
                    const Text('WPM'),
                    Expanded(
                      child: Slider(
                        value: wpm,
                        min: 120,
                        max: 800,
                        divisions: 34,
                        label: wpm.round().toString(),
                        onChanged: (v) => setState(() => wpm = v),
                        onChangeEnd: (_) {
                          if (timer != null) _play();
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Row(
                  children: [
                    const Text('Font'),
                    Expanded(
                      child: Slider(
                        value: fontSize,
                        min: 18,
                        max: 44,
                        divisions: 26,
                        label: fontSize.round().toString(),
                        onChanged: (v) => setState(() => fontSize = v),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: LinearProgressIndicator(
            value: index / (words.isNotEmpty ? words.length : 1),
          ),
        ),
      ),
    );
  }
}
