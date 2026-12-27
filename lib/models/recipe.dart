import 'meal.dart';

class Ingredient {
  const Ingredient(this.name, this.measure);
  final String name;
  final String measure;
}

class Recipe {
  const Recipe({
    required this.meal,
    required this.category,
    required this.origin,
    required this.ingredients,
    required this.instructions,
    this.video,
  });

  final Meal meal;
  final String category;
  final String origin;
  final List<Ingredient> ingredients;
  final List<String> instructions;
  final Uri? video;

  factory Recipe.fromJson(Map<String, dynamic> json) {
    String read(String key) => (json[key] as String? ?? '').trim();

    final ingredients = <Ingredient>[];
    // The API pairs numbered fields, sometimes with gaps or empty measures.
    for (var i = 1; i <= 20; i++) {
      final name = read('strIngredient$i');
      if (name.isNotEmpty) {
        ingredients.add(Ingredient(name, read('strMeasure$i')));
      }
    }
    final country = read('strCountry');
    final area = read('strArea');
    return Recipe(
      meal: Meal.fromJson(json),
      category: read('strCategory'),
      origin: country.isNotEmpty ? country : (area == 'Unknown' ? '' : area),
      ingredients: ingredients,
      instructions: read('strInstructions')
          .split(RegExp(r'[\r\n]+'))
          .map((line) => line.trim())
          .where((line) => line.isNotEmpty)
          .toList(),
      video: _youtubeUrl(read('strYoutube')),
    );
  }

  static Uri? _youtubeUrl(String value) {
    final uri = Uri.tryParse(value);
    if (uri == null || !{'https', 'http'}.contains(uri.scheme)) return null;
    if (uri.host == 'youtu.be' ||
        uri.host == 'youtube.com' ||
        uri.host.endsWith('.youtube.com')) {
      return uri.replace(scheme: 'https');
    }
    return null;
  }
}
