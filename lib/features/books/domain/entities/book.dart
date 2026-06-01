class Book {

  final int? id;

  final String title;

  final int authorId;

  final String authorName;

  final String? imagePath;

  final bool isRead;

  final int sortOrder;

  Book({
    this.id,
    required this.title,
    required this.authorId,
    required this.authorName,
    this.imagePath,
    required this.isRead,
    required this.sortOrder,
  });
}