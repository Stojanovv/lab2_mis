class MealPreview {
  final String id;
  final String title;
  final String thumbnail;

  const MealPreview({required this.id, required this.title, required this.thumbnail});

  MealPreview.fromMap(Map<String, dynamic> map)
      : id = map['idMeal'] ?? '',
        title = map['strMeal'] ?? '',
        thumbnail = map['strMealThumb'] ?? '';
}
