import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../theme.dart';

class FoodImage extends StatelessWidget {
  const FoodImage(this.url, {super.key, this.fit = BoxFit.cover});
  final String url;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    const missing = Center(child: Icon(Icons.restaurant_rounded, color: muted));
    return ExcludeSemantics(
      child: url.isEmpty
          ? missing
          : CachedNetworkImage(
              imageUrl: url,
              fit: fit,
              width: double.infinity,
              height: double.infinity,
              fadeInDuration: const Duration(milliseconds: 150),
              errorWidget: (_, _, _) => missing,
            ),
    );
  }
}
