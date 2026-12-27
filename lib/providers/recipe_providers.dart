import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../models/recipe.dart';
import '../repositories/recipe_repository.dart';
import '../services/meal_api.dart';

final repositoryProvider = Provider((ref) {
  final client = Dio(
    BaseOptions(
      baseUrl: 'https://www.themealdb.com/api/json/v1/1/',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );
  ref.onDispose(() => client.close(force: true));
  return RecipeRepository(MealApi(client));
});

final categoriesProvider = FutureProvider<List<MealCategory>>(
  (ref) => ref.watch(repositoryProvider).categories(),
);

final mealsProvider = FutureProvider.autoDispose.family<List<Meal>, String>(
  (ref, category) => ref.watch(repositoryProvider).meals(category),
);

typedef MealSearch = ({String category, String query});

final searchProvider = FutureProvider.autoDispose
    .family<List<Meal>, MealSearch>((ref, search) async {
      final repository = ref.watch(repositoryProvider);
      final meals = ref.watch(mealsProvider(search.category).future);
      final token = CancelToken();
      ref.onDispose(token.cancel);
      await Future<void>.delayed(const Duration(milliseconds: 300));
      if (!ref.mounted) return [];
      final categoryMeals = await meals;
      if (!ref.mounted) return [];
      return repository.search(search.query, categoryMeals, token);
    });

// A null ID requests a fresh random recipe when the detail screen opens.
final recipeProvider = FutureProvider.autoDispose.family<Recipe, String?>(
  (ref, id) => ref.watch(repositoryProvider).recipe(id),
);
