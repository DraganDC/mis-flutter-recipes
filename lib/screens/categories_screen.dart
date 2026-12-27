import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../providers/recipe_providers.dart';
import '../widgets/browse_view.dart';
import '../widgets/category_card.dart';

class CategoriesScreen extends ConsumerStatefulWidget {
  const CategoriesScreen({super.key});

  @override
  ConsumerState<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends ConsumerState<CategoriesScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider);
    return BrowseView<MealCategory>(
      query: _query,
      onChanged: (text) => setState(() => _query = text.toLowerCase()),
      results: categories.whenData(
        (items) => items
            .where((item) => item.name.toLowerCase().contains(_query))
            .toList(),
      ),
      retry: () => ref.invalidate(categoriesProvider),
      buildSliver: (items) => SliverList.separated(
        itemCount: items.length,
        itemBuilder: (_, index) => CategoryCard(items[index]),
        separatorBuilder: (_, _) => const SizedBox(height: 12),
      ),
    );
  }
}
