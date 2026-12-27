import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../theme.dart';
import 'food_image.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard(this.category, {super.key});
  final MealCategory category;

  Color get _tint => switch (category.name) {
    'Beef' || 'Pork' || 'Goat' => const Color(0xfffbece2),
    'Pasta' || 'Chicken' || 'Breakfast' => const Color(0xfffcf2d9),
    'Dessert' || 'Starter' => const Color(0xfff9e9eb),
    'Seafood' || 'Side' => const Color(0xffe4eff4),
    _ => mint,
  };

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    shape: cardShape,
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: () =>
          context.push('/category/${Uri.encodeComponent(category.name)}'),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            Flexible(
              flex: 10,
              child: Container(
                constraints: const BoxConstraints(maxWidth: 136),
                height: 96,
                decoration: BoxDecoration(
                  color: _tint,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: FoodImage(category.imageUrl, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              flex: 17,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.name,
                    style: heading.copyWith(fontSize: 18, letterSpacing: -0.35),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    category.description,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      color: muted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right_rounded, color: muted, size: 20),
          ],
        ),
      ),
    ),
  );
}
