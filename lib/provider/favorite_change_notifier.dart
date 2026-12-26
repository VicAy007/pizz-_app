import 'package:flutter/widgets.dart';
import 'package:pizza_resto/data/recipe_data_base.dart';
import 'package:pizza_resto/models/recipe.dart';

class FavoritechangeNotifier with ChangeNotifier {
  Recipe recipe;

  FavoritechangeNotifier(this.recipe);

  bool get isFavorited => recipe.isFavorite;

  int get favoriteCount => recipe.favoriteCount + (recipe.isFavorite ? 1 : 0);

  set isFavorited(bool isFavorited) {
    recipe.isFavorite = isFavorited;
    RecipeDataBase.instance.updateRecipe(recipe);
    notifyListeners();
  }
}
