import 'package:material_ui/material_ui.dart';

import '../models/recipe.dart';
import '../theme.dart';

class IngredientList extends StatelessWidget {
  const IngredientList(this.ingredients, {super.key});
  final List<Ingredient> ingredients;

  @override
  Widget build(BuildContext context) {
    if (ingredients.isEmpty) return const Text('No ingredients listed.');
    return Material(
      shape: cardShape,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            for (final (i, item) in ingredients.indexed) ...[
              if (i > 0) const Divider(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 13),
                child: Row(
                  children: [
                    const Icon(Icons.circle, size: 7, color: pine),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 3,
                      child: Text(
                        item.name,
                        style: const TextStyle(fontSize: 16, color: ink),
                      ),
                    ),
                    if (item.measure.isNotEmpty) ...[
                      const SizedBox(width: 12),
                      Flexible(
                        flex: 2,
                        child: Text(
                          item.measure,
                          textAlign: TextAlign.end,
                          style: const TextStyle(
                            fontSize: 15,
                            color: pine,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
