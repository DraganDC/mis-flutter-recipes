import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'screens/categories_screen.dart';
import 'screens/meals_screen.dart';
import 'screens/recipe_screen.dart';
import 'theme.dart';

void main() {
  runApp(ProviderScope(retry: (_, _) => null, child: const RecipesApp()));
}

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, _) => const CategoriesScreen()),
    GoRoute(
      path: '/category/:name',
      builder: (_, state) =>
          MealsScreen(category: state.pathParameters['name']!),
    ),
    GoRoute(
      path: '/recipe/:id',
      builder: (_, state) => RecipeScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(path: '/random', builder: (_, _) => const RecipeScreen()),
  ],
);

class RecipesApp extends StatelessWidget {
  const RecipesApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    title: 'recipes-lab-223149',
    debugShowCheckedModeBanner: false,
    theme: appTheme,
    routerConfig: _router,
  );
}
