import '../../domain/entities/author.dart';
import '../../domain/repositories/author_repository.dart';

import '../datasource/author_local_datasource.dart';

class AuthorRepositoryImpl
    implements AuthorRepository {

  final datasource =
      AuthorLocalDatasource();

  @override
  Future<List<Author>> getAuthors() async {

    return datasource.getAuthors();
  }

  @override
  Future<void> addAuthor(
    String name,
  ) async {

    await datasource.addAuthor(
      name,
    );
  }
}