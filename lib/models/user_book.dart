import 'book.dart';

class UserBook {
  final String id;
  final Book book;
  final DateTime addedAt;
  final DateTime? lastReadAt;
  final int currentPosition; // позиция в тексте
  final double progress; // 0.0 - 1.0
  final List<String> bookmarks;
  final Map<String, dynamic> settings; // настройки чтения

  const UserBook({
    required this.id,
    required this.book,
    required this.addedAt,
    this.lastReadAt,
    this.currentPosition = 0,
    this.progress = 0.0,
    this.bookmarks = const [],
    this.settings = const {},
  });

  factory UserBook.fromBook(Book book) => UserBook(
    id: '${book.id}_${DateTime.now().millisecondsSinceEpoch}',
    book: book,
    addedAt: DateTime.now(),
  );

  factory UserBook.fromJson(Map<String, dynamic> json) => UserBook(
    id: json['id'] as String,
    book: Book.fromJson(json['book'] as Map<String, dynamic>),
    addedAt: DateTime.parse(json['addedAt'] as String),
    lastReadAt: json['lastReadAt'] != null
        ? DateTime.parse(json['lastReadAt'] as String)
        : null,
    currentPosition: json['currentPosition'] as int? ?? 0,
    progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
    bookmarks: (json['bookmarks'] as List?)?.cast<String>() ?? const [],
    settings: (json['settings'] as Map<String, dynamic>?) ?? const {},
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'book': book.toJson(),
    'addedAt': addedAt.toIso8601String(),
    'lastReadAt': lastReadAt?.toIso8601String(),
    'currentPosition': currentPosition,
    'progress': progress,
    'bookmarks': bookmarks,
    'settings': settings,
  };

  UserBook copyWith({
    String? id,
    Book? book,
    DateTime? addedAt,
    DateTime? lastReadAt,
    int? currentPosition,
    double? progress,
    List<String>? bookmarks,
    Map<String, dynamic>? settings,
  }) => UserBook(
    id: id ?? this.id,
    book: book ?? this.book,
    addedAt: addedAt ?? this.addedAt,
    lastReadAt: lastReadAt ?? this.lastReadAt,
    currentPosition: currentPosition ?? this.currentPosition,
    progress: progress ?? this.progress,
    bookmarks: bookmarks ?? this.bookmarks,
    settings: settings ?? this.settings,
  );
}
