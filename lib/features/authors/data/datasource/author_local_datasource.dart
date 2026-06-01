import '../../../../../core/database/database_helper.dart';
import '../models/author_model.dart';

class AuthorLocalDatasource {

  Future<List<AuthorModel>> getAuthors() async {

    final db =
        await DatabaseHelper.instance.database;

    final result =
        await db.query('authors');

    return result
        .map(
          (e) => AuthorModel.fromMap(e),
        )
        .toList();
  }

  Future<void> addAuthor(
    String name,
  ) async {

    final db =
        await DatabaseHelper.instance.database;

    await db.insert(
      'authors',
      {
        'name': name,
      },
    );
  }
}