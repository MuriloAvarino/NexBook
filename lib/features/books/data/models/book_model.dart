import '../../domain/entities/book.dart';

class BookModel extends Book {

  BookModel({
    super.id,
    required super.title,
    required super.authorId,
    required super.authorName,
    super.imagePath,
    required super.isRead,
    required super.sortOrder,
  });

  factory BookModel.fromMap(
    Map<String, dynamic> map,
  ) {

    return BookModel(
      id: map['id'],
      title: map['title'],
      authorId: map['author_id'],
      authorName: map['author_name'],
      imagePath: map['image_path'],
      isRead: map['is_read'] == 1,
      sortOrder: map['sort_order'],
    );
  }

  Map<String, dynamic> toMap() {

    return {
      'id': id,
      'title': title,
      'author_id': authorId,
      'image_path': imagePath,
      'is_read': isRead ? 1 : 0,
      'sort_order': sortOrder,
    };
  }
}