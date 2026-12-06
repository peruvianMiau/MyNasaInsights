import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:my_nasa_insights/core/constants/api_constants.dart';
import 'package:my_nasa_insights/core/errors/api_exception.dart';
import 'package:my_nasa_insights/features/apod/infrastructure/remote/apod_dto.dart';

class ApodApi {
  Future<List<ApodDto>> getApodItems() async {
    final Uri url = Uri.https(ApiConstants.host, ApiConstants.apodPath, {
      'api_key': ApiConstants.apiKey,
      'start_date': ApiConstants.startDate,
      'end_date': ApiConstants.endDate,
      'thumbs': 'true', // thumbnail for video entries
    });

    try {
      final http.Response response = await http.get(url);

      if (response.statusCode == HttpStatus.ok) {
        final List results = jsonDecode(response.body) as List;
        return results
            .map((json) => ApodDto.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      if (response.statusCode == HttpStatus.tooManyRequests) {
        throw const ApiException(
            'API rate limit reached. Use your own NASA API key.');
      }
      if (response.statusCode == HttpStatus.forbidden) {
        throw const ApiException('Invalid NASA API key.');
      }
      throw ApiException('Request failed (${response.statusCode})');
    } on SocketException {
      throw const ApiException('No internet connection');
    } on http.ClientException {
      throw const ApiException('No internet connection');
    } on FormatException {
      throw const ApiException('Unexpected server response');
    }
  }
}
