import '../../data/repositories/author_repository_impl.dart';
import '../../domain/entities/author.dart';
import '../../domain/usecases/get_authors.dart';

class AuthorController {

  final repository =
      AuthorRepositoryImpl();

  List<Author> authors = [];

  Future<void> loadAuthors() async {

    authors = await GetAuthors(
      repository,
    ).call();
  }

  Future<void> addAuthor(
    String name,
  ) async {

    await repository.addAuthor(
      name,
    );

    await loadAuthors();
  }
}