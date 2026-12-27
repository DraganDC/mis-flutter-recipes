class MealCategory {
  const MealCategory({
    required this.name,
    required this.imageUrl,
    required this.description,
  });

  final String name;
  final String imageUrl;
  final String description;

  factory MealCategory.fromJson(Map<String, dynamic> json) {
    final description = (json['strCategoryDescription'] as String? ?? '')
        .replaceAll(RegExp(r'\[\d+\]'), '')
        .trim();
    return MealCategory(
      name: (json['strCategory'] as String).trim(),
      imageUrl: json['strCategoryThumb'] as String? ?? '',
      description: description.split(RegExp(r'(?<=[.!?])\s+')).first,
    );
  }
}
