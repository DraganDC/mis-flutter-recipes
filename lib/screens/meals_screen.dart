import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../providers/recipe_providers.dart';
import '../widgets/browse_view.dart';
import '../widgets/meal_card.dart';

class MealsScreen extends ConsumerStatefulWidget {
  const MealsScreen({super.key, required this.category});
  final String category;

  @override
  ConsumerState<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends ConsumerState<MealsScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final category = widget.category;
    final meals = ref.watch(mealsProvider(category));
    final search = searchProvider((category: category, query: _query));
    final searching = _query.isNotEmpty && meals.hasValue;

    return BrowseView<Meal>(
      category: category,
      query: _query,
      onChanged: (value) => setState(() => _query = value),
      results: searching ? ref.watch(search) : meals,
      retry: () {
        if (searching) {
          ref.invalidate(search);
        } else {
          ref.invalidate(mealsProvider(category));
        }
      },
      buildSliver: (items) => SliverLayoutBuilder(
        builder: (_, constraints) {
          const spacing = 14.0;
          final width = constraints.crossAxisExtent;
          final columns = (width / 166).floor().clamp(width < 270 ? 1 : 2, 5);
          final tileWidth = (width - spacing * (columns - 1)) / columns;
          final labelHeight =
              MediaQuery.textScalerOf(context).scale(16) * 2.65 + 24;
          return SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              mainAxisExtent: tileWidth * 0.86 + labelHeight,
              mainAxisSpacing: spacing,
              crossAxisSpacing: spacing,
            ),
            itemCount: items.length,
            itemBuilder: (_, index) =>
                MealCard(items[index], labelHeight: labelHeight),
          );
        },
      ),
    );
  }
}
