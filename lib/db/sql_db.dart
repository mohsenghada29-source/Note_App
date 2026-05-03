import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
class SqlHelper {
  static Database? _database;
  Future<Database?> getDb() async {
    if (_database == null) {
      return _database = await init();
      } else {
        return _database;
      }
    
  }
  init() async {
    String dBpath = await getDatabasesPath();
    String path = join(dBpath, "sql.db");

    return await openDatabase(
      path,
      version: 3,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE test (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            desc TEXT NOT NULL,
            date TEXT NOT NULL,
            status INTEGER NOT NULL
          )
        ''');
      },
  
    );
  }

  Future<int> inserOP({required Map<String, dynamic> data}) async {
    Database? mydb = await getDb();
    return await mydb!.insert("test", data);
  }

  Future<List<Map<String, dynamic>>> readOp() async {
    Database? mydb = await getDb();
    return await mydb!.query("test");
  }
  Future<int> updateOp({
    required Map<String, dynamic> values,
    required List<dynamic> id,
  }) async {
    Database? mydb = await getDb();
    return await mydb!.update("test", values, where: "id=?", whereArgs: id);
  }
   Future<int> deleteOP({required int id}) async {
    Database? mydb = await getDb();
    return await mydb!.delete("test",where: "id=?",whereArgs: [id]);
  }

}