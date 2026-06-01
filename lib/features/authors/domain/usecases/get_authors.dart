import '../entities/author.dart';
import '../repositories/author_repository.dart';

class GetAuthors {

  final AuthorRepository repository;

  GetAuthors(
    this.repository,
  );

  Future<List<Author>> call() {

    return repository.getAuthors();
  }
}