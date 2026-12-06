import 'package:flutter/material.dart';
import 'package:my_nasa_insights/core/errors/api_exception.dart';
import 'package:my_nasa_insights/features/apod/domain/apod_item.dart';
import 'package:my_nasa_insights/features/favorites/application/add_favorite_use_case.dart';
import 'package:my_nasa_insights/features/favorites/application/get_favorites_use_case.dart';
import 'package:my_nasa_insights/features/favorites/application/remove_favorite_use_case.dart';

class FavoritesViewModel extends ChangeNotifier {
  final GetFavoritesUseCase _getFavorites;
  final AddFavoriteUseCase _addFavorite;
  final RemoveFavoriteUseCase _removeFavorite;

  List<ApodItem> _favorites = [];
  String? _errorMessage;

  List<ApodItem> get favorites => _favorites;
  String? get errorMessage => _errorMessage;

  FavoritesViewModel({
    required GetFavoritesUseCase getFavorites,
    required AddFavoriteUseCase addFavorite,
    required RemoveFavoriteUseCase removeFavorite,
  })  : _getFavorites = getFavorites,
        _addFavorite = addFavorite,
        _removeFavorite = removeFavorite;

  bool isFavorite(String date) => _favorites.any((item) => item.date == date);

  Future<void> loadFavorites() async {
    try {
      _favorites = await _getFavorites.execute();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = errorToMessage(e);
    } finally {
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(ApodItem item) async {
    if (isFavorite(item.date)) {
      await removeFavorite(item.date);
    } else {
      await _addFavorite.execute(item);
      await loadFavorites();
    }
  }

  Future<void> removeFavorite(String date) async {
    await _removeFavorite.execute(date);
    await loadFavorites();
  }
}
