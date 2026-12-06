import 'package:my_nasa_insights/features/apod/domain/apod_item.dart';

abstract class FavoriteRepository {
  Future<List<ApodItem>> getFavorites();
  Future<void> addFavorite(ApodItem item);
  Future<void> removeFavorite(String date);
}
