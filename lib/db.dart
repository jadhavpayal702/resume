import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class ResumeDB {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;

    _db = await createDB();
    return _db!;
  }

  Future<Database> createDB() async {
    final path = join(await getDatabasesPath(), "ResumeDB.db");

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE Resume(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            
            fontColor TEXT,
            bgColor TEXT,
            fontSize REAL
          )
        ''');
      },
    );
  }

  // INSERT
  Future<int> insertResume(Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert("Resume", data);
  }

  // READ
  Future<List<Map<String, dynamic>>> getResume() async {
    final db = await database;
    return await db.query("Resume");
  }

  // UPDATE
  // Future<int> updateResume(Map<String, dynamic> data, int id) async {
  //   final db = await database;
  //   return await db.update("Resume", data, where: "id = ?", whereArgs: [id]);
  //}

  // DELETE
  Future<int> deleteResume(int id) async {
    final db = await database;
    return await db.delete("Resume", where: "id = ?", whereArgs: [id]);
  }
}
