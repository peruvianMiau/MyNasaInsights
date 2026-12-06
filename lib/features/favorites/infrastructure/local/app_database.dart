import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final String path = join(await getDatabasesPath(), 'my_nasa_insights.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE favorites (
            date TEXT PRIMARY KEY,
            title TEXT,
            explanation TEXT,
            media_type TEXT,
            image_url TEXT,
            copyright TEXT
          )
        ''');
      },
    );
  }
}
