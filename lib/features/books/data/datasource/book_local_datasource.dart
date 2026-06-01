import '../../../../../core/database/database_helper.dart';
import '../models/book_model.dart';

class BookLocalDatasource {

  Future<void> addBook(
    BookModel book,
  ) async {

    final db =
        await DatabaseHelper.instance.database;

    await db.insert(
      'books',
      book.toMap(),
    );
  }

  Future<List<BookModel>> getBooks() async {

    final db =
        await DatabaseHelper.instance.database;

    final result =
        await db.rawQuery('''
      SELECT
        books.id,
        books.title,
        books.author_id,
        authors.name AS author_name,
        books.image_path,
        books.is_read,
        books.sort_order

      FROM books

      INNER JOIN authors
      ON authors.id = books.author_id

      ORDER BY books.sort_order ASC
    ''');

    return result
        .map(
          (e) => BookModel.fromMap(e),
        )
        .toList();
  }

  Future<void> markAsRead(
    int id,
    bool read,
  ) async {

    final db =
        await DatabaseHelper.instance.database;

    await db.update(
      'books',
      {
        'is_read': read ? 1 : 0,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> updateOrder(
    List<BookModel> books,
  ) async {

    final db =
        await DatabaseHelper.instance.database;

    for (int i = 0; i < books.length; i++) {

      await db.update(
        'books',
        {
          'sort_order': i,
        },
        where: 'id = ?',
        whereArgs: [
          books[i].id,
        ],
      );
    }
  }
}