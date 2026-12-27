import 'package:dio/dio.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../models/recipe.dart';
import '../services/meal_api.dart';

class RecipeRepository {
  RecipeRepository(this._api);
  final MealApi _api;

  Future<List<MealCategory>> categories() async =>
      (await _api.categories()).map(MealCategory.fromJson).toList();

  Future<List<Meal>> meals(String category) async =>
      (await _api.meals(category)).map(Meal.fromJson).toList();

  Future<List<Meal>> search(
    String query,
    List<Meal> categoryMeals,
    CancelToken cancel,
  ) async {
    final results = await _api.search(query, cancel);
    final ids = results.map((row) => row['idMeal']).toSet();
    final term = query.toLowerCase();
    // Search is global and may be truncated. Keep membership and ordering
    // from filter.php and include any omitted name matches in that category.
    return categoryMeals
        .where(
          (meal) =>
              ids.contains(meal.id) || meal.name.toLowerCase().contains(term),
        )
        .toList();
  }

  Future<Recipe> recipe(String? id) async =>
      Recipe.fromJson(await _api.recipe(id));
}
