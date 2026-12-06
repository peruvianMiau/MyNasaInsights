import 'package:flutter_test/flutter_test.dart';
import 'package:my_nasa_insights/features/home/application/get_assigned_api_use_case.dart';
import 'package:my_nasa_insights/features/home/domain/assigned_api.dart';

void main() {
  const useCase = GetAssignedApiUseCase();

  test('odd last digit -> APOD', () {
    final result = useCase.execute('u202415749');
    expect(result.lastDigit, 9);
    expect(result.api, AssignedApi.apod);
  });

  test('even last digit -> Mars Rover Photos', () {
    expect(useCase.execute('u202415748').api, AssignedApi.marsRoverPhotos);
  });
}
