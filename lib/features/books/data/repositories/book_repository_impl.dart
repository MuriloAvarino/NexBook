import '../../domain/entities/book.dart';
import '../../domain/repositories/book_repository.dart';

import '../datasource/book_local_datasource.dart';
import '../models/book_model.dart';

class BookRepositoryImpl
    implements BookRepository {

  final datasource =
      BookLocalDatasource();

  @override
  Future<void> addBook(
    Book book,
  ) async {

    await datasource.addBook(
      BookModel(
        title: book.title,
        authorId: book.authorId,
        authorName: book.authorName,
        imagePath: book.imagePath,
        isRead: book.isRead,
        sortOrder: book.sortOrder,
      ),
    );
  }

  @override
  Future<List<Book>> getBooks() async {

    return datasource.getBooks();
  }

  @override
  Future<void> markAsRead(
    int id,
    bool read,
  ) async {

    await datasource.markAsRead(
      id,
      read,
    );
  }

  @override
  Future<void> updateOrder(
    List<Book> books,
  ) async {

    await datasource.updateOrder(
      books
          .map(
            (e) => BookModel(
              id: e.id,
              title: e.title,
              authorId: e.authorId,
              authorName: e.authorName,
              imagePath: e.imagePath,
              isRead: e.isRead,
              sortOrder: e.sortOrder,
            ),
          )
          .toList(),
    );
  }
}