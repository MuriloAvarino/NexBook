import '../entities/book.dart';

abstract class BookRepository {

  Future<void> addBook(
    Book book,
  );

  Future<List<Book>> getBooks();

  Future<void> markAsRead(
    int id,
    bool read,
  );

  Future<void> updateOrder(
    List<Book> books,
  );
}