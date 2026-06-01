import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'migrations.dart';

class DatabaseHelper {

  static final DatabaseHelper instance =
      DatabaseHelper._();

  DatabaseHelper._();

  Database? _database;

  Future<Database> get database async {

    _database ??=
        await _initDatabase();

    return _database!;
  }

  Future<Database> _initDatabase() async {

    final path = join(
      await getDatabasesPath(),
      'nexbook.db',
    );

    return await openDatabase(
      path,
      version: 1,
      onCreate: (
        db,
        version,
      ) async {

        await db.execute(
          Migrations.createAuthorsTable,
        );

        await db.execute(
          Migrations.createBooksTable,
        );
      },
    );
  }
}