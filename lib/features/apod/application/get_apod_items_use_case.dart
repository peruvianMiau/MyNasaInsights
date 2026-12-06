import 'package:my_nasa_insights/features/apod/domain/apod_item.dart';
import 'package:my_nasa_insights/features/apod/domain/apod_repository.dart';

class GetApodItemsUseCase {
  final ApodRepository _repository;

  const GetApodItemsUseCase({required ApodRepository repository})
      : _repository = repository;

  Future<List<ApodItem>> execute() async {
    return await _repository.getApodItems();
  }
}
