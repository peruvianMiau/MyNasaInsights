import 'package:my_nasa_insights/features/apod/domain/apod_item.dart';
import 'package:my_nasa_insights/features/apod/domain/apod_repository.dart';
import 'package:my_nasa_insights/features/apod/infrastructure/remote/apod_api.dart';
import 'package:my_nasa_insights/features/apod/infrastructure/remote/apod_dto.dart';

class ApodRepositoryImpl implements ApodRepository {
  final ApodApi _api;

  const ApodRepositoryImpl({required ApodApi api}) : _api = api;

  @override
  Future<List<ApodItem>> getApodItems() async {
    final List<ApodDto> dtos = await _api.getApodItems();
    return dtos
        .map(
          (dto) => ApodItem(
            date: dto.date,
            title: dto.title,
            explanation: dto.explanation,
            mediaType: dto.mediaType,
            imageUrl: dto.mediaType == 'image' ? dto.url : (dto.thumbnailUrl ?? ''),
            copyright: (dto.copyright == null || dto.copyright!.isEmpty)
                ? 'NASA / Public domain'
                : dto.copyright!,
          ),
        )
        .toList();
  }
}
