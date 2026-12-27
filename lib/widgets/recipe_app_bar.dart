import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class RecipeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const RecipeAppBar({super.key, this.title, this.showRandom = true});
  final String? title;
  final bool showRandom;

  @override
  Size get preferredSize => const Size.fromHeight(68);

  @override
  Widget build(BuildContext context) {
    final compact =
        MediaQuery.sizeOf(context).width < 360 ||
        MediaQuery.textScalerOf(context).scale(16) > 19;
    return AppBar(
      titleSpacing: title == null ? 20 : 0,
      title: title != null
          ? Text(title!, overflow: TextOverflow.ellipsis)
          : const Row(
              children: [
                Image(
                  image: AssetImage('assets/logo.png'),
                  width: 38,
                  height: 38,
                ),
                SizedBox(width: 10),
                Flexible(
                  child: Text(
                    'Recipes',
                    maxLines: 1,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 26,
                      letterSpacing: -1,
                    ),
                  ),
                ),
              ],
            ),
      actions: [
        if (showRandom)
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: Tooltip(
              message: 'Random recipe',
              child: FilledButton(
                onPressed: () => context.push('/random'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(42, 42),
                  padding: EdgeInsets.symmetric(horizontal: compact ? 10 : 16),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.shuffle_rounded, size: 20),
                    if (!compact) ...[
                      const SizedBox(width: 7),
                      const Text(
                        'Random',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
