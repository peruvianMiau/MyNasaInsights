import 'package:my_nasa_insights/features/favorites/infrastructure/local/app_database.dart';
import 'package:my_nasa_insights/features/favorites/infrastructure/local/favorite_entity.dart';
import 'package:sqflite/sqflite.dart';

class FavoriteDao {
  final AppDatabase _appDatabase;

  const FavoriteDao({required AppDatabase appDatabase})
      : _appDatabase = appDatabase;

  Future<void> insertFavorite(FavoriteEntity favorite) async {
    final db = await _appDatabase.database;
    await db.insert(
      'favorites',
      favorite.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteFavorite(String date) async {
    final db = await _appDatabase.database;
    await db.delete('favorites', where: 'date = ?', whereArgs: [date]);
  }

  Future<List<FavoriteEntity>> getAllFavorites() async {
    final db = await _appDatabase.database;
    final List<Map<String, dynamic>> maps =
        await db.query('favorites', orderBy: 'date DESC');
    return maps.map((map) => FavoriteEntity.fromMap(map)).toList();
  }
}
