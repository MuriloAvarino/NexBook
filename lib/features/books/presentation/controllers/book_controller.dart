import '../../data/repositories/book_repository_impl.dart';

import '../../domain/entities/book.dart';
import '../../domain/entities/book_filter.dart';

import '../../domain/usecases/add_book.dart';
import '../../domain/usecases/get_books.dart';

class BookController {

  final repository =
      BookRepositoryImpl();

  List<Book> books = [];

  Future<void> loadBooks() async {

    books = await GetBooks(
      repository,
    ).call();
  }

  Future<void> addBook({
    required String title,
    required int authorId,
    required String authorName,
    String? imagePath,
  }) async {

    await AddBook(
      repository,
    ).call(
      Book(
        title: title,
        authorId: authorId,
        authorName: authorName,
        imagePath: imagePath,
        isRead: false,
        sortOrder: books.length,
      ),
    );

    await loadBooks();
  }

  Future<void> markBookAsRead(
    int id,
    bool isRead,
  ) async {

    await repository.markAsRead(
      id,
      isRead,
    );

    await loadBooks();
  }

  Future<void> reorderBooks(
    int oldIndex,
    int newIndex,
  ) async {

    if (newIndex > oldIndex) {
      newIndex--;
    }

    final item =
        books.removeAt(oldIndex);

    books.insert(
      newIndex,
      item,
    );

    await repository.updateOrder(
      books,
    );

    await loadBooks();
  }

  List<Book> getFilteredBooks(
    BookFilter filter,
  ) {

    switch (filter) {

      case BookFilter.read:
        return books
            .where(
              (e) => e.isRead,
            )
            .toList();

      case BookFilter.unread:
        return books
            .where(
              (e) => !e.isRead,
            )
            .toList();

      case BookFilter.all:
        return books;
    }
  }
}