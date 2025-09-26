import 'package:flutter/material.dart';
import 'package:meals_app/models/meal.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<Meal> _favoriteMeals = [];

  List<Meal> get favoriteMeals => _favoriteMeals;

  bool isFavorite(Meal meal) {
    return _favoriteMeals.any((element) => element.id == meal.id);
  }

  void toggleFavorite(Meal meal) {
    if (isFavorite(meal)) {
      _favoriteMeals.removeWhere((element) => element.id == meal.id);
    } else {
      _favoriteMeals.add(meal);
    }
    notifyListeners();
  }
}