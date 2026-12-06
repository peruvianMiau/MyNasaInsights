import 'package:my_nasa_insights/features/apod/domain/apod_item.dart';
import 'package:my_nasa_insights/features/favorites/domain/favorite_repository.dart';
import 'package:my_nasa_insights/features/favorites/infrastructure/local/favorite_dao.dart';
import 'package:my_nasa_insights/features/favorites/infrastructure/local/favorite_entity.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteDao _dao;

  const FavoriteRepositoryImpl({required FavoriteDao dao}) : _dao = dao;

  @override
  Future<List<ApodItem>> getFavorites() async {
    final List<FavoriteEntity> entities = await _dao.getAllFavorites();
    return entities
        .map(
          (entity) => ApodItem(
            date: entity.date,
            title: entity.title,
            explanation: entity.explanation,
            mediaType: entity.mediaType,
            imageUrl: entity.imageUrl,
            copyright: entity.copyright,
          ),
        )
        .toList();
  }

  @override
  Future<void> addFavorite(ApodItem item) {
    return _dao.insertFavorite(
      FavoriteEntity(
        date: item.date,
        title: item.title,
        explanation: item.explanation,
        mediaType: item.mediaType,
        imageUrl: item.imageUrl,
        copyright: item.copyright,
      ),
    );
  }

  @override
  Future<void> removeFavorite(String date) => _dao.deleteFavorite(date);
}
