import 'package:my_nasa_insights/features/apod/domain/apod_item.dart';
import 'package:my_nasa_insights/features/favorites/domain/favorite_repository.dart';

class AddFavoriteUseCase {
  final FavoriteRepository _repository;

  const AddFavoriteUseCase({required FavoriteRepository repository})
      : _repository = repository;

  Future<void> execute(ApodItem item) => _repository.addFavorite(item);
}
