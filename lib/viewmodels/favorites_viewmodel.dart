import 'package:flutter/material.dart';
import '../core/services/local_storage_service.dart';
import '../data/models/debris_model.dart';

/// VIEWMODEL — gerencia favoritos com persistência via SharedPreferences.
class FavoritesViewModel extends ChangeNotifier {
  final LocalStorageService _storage;

  FavoritesViewModel(this._storage);

  List<String> _favoriteIds = [];

  List<String> get favoriteIds => _favoriteIds;

  void init() {
    _favoriteIds = _storage.getFavoriteIds();
    notifyListeners();
  }

  bool isFavorite(String id) => _favoriteIds.contains(id);

  Future<void> toggleFavorite(DebrisModel debris) async {
    if (isFavorite(debris.id)) {
      await _storage.removeFavorite(debris.id);
      _favoriteIds.remove(debris.id);
    } else {
      await _storage.addFavorite(debris.id);
      _favoriteIds.add(debris.id);
    }
    notifyListeners();
  }

  int get count => _favoriteIds.length;
}
