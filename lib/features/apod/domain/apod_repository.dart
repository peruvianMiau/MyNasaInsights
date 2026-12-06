import 'package:my_nasa_insights/features/apod/domain/apod_item.dart';

abstract class ApodRepository {
  Future<List<ApodItem>> getApodItems();
}
