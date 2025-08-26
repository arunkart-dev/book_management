import 'package:book_management/model/bookmodel.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Dbhelper {
  Dbhelper.privateconstructor();
  static final Dbhelper instance = Dbhelper.privateconstructor();
  static Database? _db;
  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initdb();
    return _db!;
  }

  Future<Database> initdb() async {
    final path = join(await getDatabasesPath(), 'books.db');
    return openDatabase(path, version: 1, onCreate: _createdb);
  }

  Future _createdb(Database db, int version) async {
    await db.execute('''
     CREATE TABLE book(
     id TEXT PRIMARY KEY ,
     bookname TEXT NOT NULL,
     author TEXT NOT NULL,
     imageurl TEXT,
     genre TEXT NOT NULL
     )
''');
  }

  Future<int> insertbook(Bookmodel book) async {
    final db = await database;
    return db.insert('book', book.toMap());
  }

  Future<List<Bookmodel>> getbooks() async {
    final db = await database;
    final result = await db.query('book', orderBy: 'id DESC');
    return result.map((e) => Bookmodel.fromMap(e)).toList();
  }

  Future<int> updatebook(Bookmodel book) async {
    final db = await database;
    return await db.update(
      'book',
      book.toMap(),
      where: 'id = ?',
      whereArgs: [book.id],
    );
  }

  Future<int> deletebook(String id) async {
    final db = await database;
    return await db.delete('book', where: 'id=?', whereArgs: [id]);
  }
}
