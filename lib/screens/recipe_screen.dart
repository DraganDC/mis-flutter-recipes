import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../models/recipe.dart';
import '../providers/recipe_providers.dart';
import '../theme.dart';
import '../widgets/food_image.dart';
import '../widgets/ingredient_list.dart';
import '../widgets/recipe_app_bar.dart';
import '../widgets/results.dart';
import '../widgets/video_button.dart';

class RecipeScreen extends ConsumerWidget {
  const RecipeScreen({super.key, this.id});
  final String? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipe = ref.watch(recipeProvider(id));
    return Scaffold(
      appBar: RecipeAppBar(
        title: id == null ? 'Random recipe' : 'Recipe',
        showRandom: false,
      ),
      body: SafeArea(
        top: false,
        child: recipe.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => ResultMessage(
            'Could not load the recipe. Check your connection.',
            retry: () => ref.invalidate(recipeProvider(id)),
          ),
          data: (value) => _RecipeBody(value),
        ),
      ),
    );
  }
}

class _RecipeBody extends StatelessWidget {
  const _RecipeBody(this.recipe);
  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    final details = [
      recipe.category,
      recipe.origin,
    ].where((text) => text.isNotEmpty).join('  •  ');
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 6, 20, 36),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: AspectRatio(
                aspectRatio: 1.35,
                child: ColoredBox(
                  color: mint,
                  child: FoodImage(recipe.meal.imageUrl),
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (details.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  details,
                  style: const TextStyle(
                    color: pine,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            Text(
              recipe.meal.name,
              style: heading.copyWith(
                fontSize: 29,
                height: 1.18,
                letterSpacing: -0.8,
              ),
            ),
            if (recipe.video case final url?) ...[
              const SizedBox(height: 16),
              Align(alignment: Alignment.centerLeft, child: VideoButton(url)),
            ],
            const SizedBox(height: 26),
            const Text('Ingredients', style: heading),
            const SizedBox(height: 12),
            IngredientList(recipe.ingredients),
            const SizedBox(height: 26),
            const Text('Instructions', style: heading),
            if (recipe.instructions.isEmpty)
              const Padding(
                padding: EdgeInsets.only(top: 12),
                child: Text('No instructions provided.'),
              ),
            for (final paragraph in recipe.instructions)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  paragraph,
                  style: const TextStyle(fontSize: 16, height: 1.6, color: ink),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
