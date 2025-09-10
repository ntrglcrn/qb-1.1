
class Book {
  final String id;
  final String title;
  final String author;
  final String description;
  final List<String> tags;
  final String cover; // asset or file path
  final String source; // 'asset' | 'file'
  final String path;   // txt path for now

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.tags,
    required this.cover,
    required this.source,
    required this.path,
  });

  factory Book.empty() => const Book(
    id: '',
    title: '',
    author: '',
    description: '',
    tags: [],
    cover: '',
    source: 'asset',
    path: '',
  );

  factory Book.fromJson(Map<String, dynamic> j) => Book(
    id: j['id'] as String,
    title: j['title'] as String,
    author: j['author'] as String? ?? '',
    description: j['description'] as String? ?? '',
    tags: (j['tags'] as List?)?.cast<String>() ?? const [],
    cover: j['cover'] as String? ?? '',
    source: j['source'] as String? ?? 'asset',
    path: j['path'] as String? ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'author': author,
    'description': description,
    'tags': tags,
    'cover': cover,
    'source': source,
    'path': path,
  };
}
