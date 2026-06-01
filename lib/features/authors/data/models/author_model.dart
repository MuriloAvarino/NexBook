import '../../domain/entities/author.dart';

class AuthorModel extends Author {

  AuthorModel({
    super.id,
    required super.name,
  });

  factory AuthorModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return AuthorModel(
      id: map['id'],
      name: map['name'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
    };
  }
}