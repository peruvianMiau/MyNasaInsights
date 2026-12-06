import 'package:my_nasa_insights/features/apod/domain/apod_item.dart';
import 'package:my_nasa_insights/features/favorites/domain/favorite_repository.dart';

class RemoveFavoriteUseCase {
  final FavoriteRepository _repository;

  const RemoveFavoriteUseCase({required FavoriteRepository repository})
      : _repository = repository;

  Future<void> execute(String date) => _repository.removeFavorite(date);
}
