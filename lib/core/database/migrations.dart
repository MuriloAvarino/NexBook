class Migrations {

  static const createAuthorsTable = '''
    CREATE TABLE authors(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL
    )
  ''';

  static const createBooksTable = '''
    CREATE TABLE books(
      id INTEGER PRIMARY KEY AUTOINCREMENT,

      title TEXT NOT NULL,

      author_id INTEGER NOT NULL,

      image_path TEXT,

      is_read INTEGER DEFAULT 0,

      sort_order INTEGER DEFAULT 0,

      FOREIGN KEY(author_id)
      REFERENCES authors(id)
    )
  ''';
}