import 'package:my_nasa_insights/features/home/domain/assigned_api.dart';

/// Odd last digit -> APOD. Even last digit -> Mars Rover Photos.
class GetAssignedApiUseCase {
  const GetAssignedApiUseCase();

  AssignedApiResult execute(String studentCode) {
    final int lastDigit = _extractLastDigit(studentCode);
    final AssignedApi api =
        lastDigit.isOdd ? AssignedApi.apod : AssignedApi.marsRoverPhotos;
    return AssignedApiResult(lastDigit: lastDigit, api: api);
  }

  int _extractLastDigit(String code) {
    for (int i = code.length - 1; i >= 0; i--) {
      final int? digit = int.tryParse(code[i]);
      if (digit != null) return digit;
    }
    throw ArgumentError('The student code has no digits: $code');
  }
}
