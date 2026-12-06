import 'package:flutter/material.dart';
import 'package:my_nasa_insights/core/errors/api_exception.dart';
import 'package:my_nasa_insights/features/apod/application/get_apod_items_use_case.dart';
import 'package:my_nasa_insights/features/apod/domain/apod_item.dart';

class ApodViewModel extends ChangeNotifier {
  final GetApodItemsUseCase _getApodItems;

  List<ApodItem> _items = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<ApodItem> get items => _items;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  ApodViewModel({required GetApodItemsUseCase getApodItems})
      : _getApodItems = getApodItems;

  Future<void> loadItems() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _items = await _getApodItems.execute();
    } catch (e) {
      _errorMessage = errorToMessage(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
