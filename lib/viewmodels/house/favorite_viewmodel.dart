import 'package:flutter/material.dart';
import '../../data/models/house_model.dart';

class FavoriteViewModel extends ChangeNotifier {
  final List<HouseModel> _favorites = [];

  List<HouseModel> get favorites => _favorites;

  bool isFavorite(HouseModel house) {
    return _favorites.any((h) => h.id == house.id);
  }

  void toggleFavorite(HouseModel house) {
    final index = _favorites.indexWhere((h) => h.id == house.id);
    if (index >= 0) {
      _favorites.removeAt(index);
    } else {
      _favorites.add(house);
    }
    notifyListeners();
  }
}
