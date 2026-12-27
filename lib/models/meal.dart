class Meal {
  const Meal({required this.id, required this.name, required this.imageUrl});

  final String id;
  final String name;
  final String imageUrl;

  factory Meal.fromJson(Map<String, dynamic> json) => Meal(
    id: json['idMeal'] as String,
    name: (json['strMeal'] as String).trim(),
    imageUrl: json['strMealThumb'] as String? ?? '',
  );
}
