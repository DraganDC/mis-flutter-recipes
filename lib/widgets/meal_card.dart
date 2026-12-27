import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../theme.dart';
import 'food_image.dart';

class MealCard extends StatelessWidget {
  const MealCard(this.meal, {super.key, required this.labelHeight});
  final Meal meal;
  final double labelHeight;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    shape: cardShape,
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: () => context.push('/recipe/${meal.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ColoredBox(color: mint, child: FoodImage(meal.imageUrl)),
          ),
          SizedBox(
            height: labelHeight,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  meal.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: ink,
                    fontSize: 16,
                    height: 1.25,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
