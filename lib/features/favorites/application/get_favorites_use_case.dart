import 'package:my_nasa_insights/features/apod/domain/apod_item.dart';
import 'package:my_nasa_insights/features/favorites/domain/favorite_repository.dart';

class GetFavoritesUseCase {
  final FavoriteRepository _repository;

  const GetFavoritesUseCase({required FavoriteRepository repository})
      : _repository = repository;

  Future<List<ApodItem>> execute() => _repository.getFavorites();
}
