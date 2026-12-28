class FoodCategory {
  final String title;
  final String thumbnail;
  final String about;

  const FoodCategory({required this.title, required this.thumbnail, required this.about});

  FoodCategory.fromMap(Map<String, dynamic> map)
      : title = map['strCategory'] ?? '',
        thumbnail = map['strCategoryThumb'] ?? '',
        about = map['strCategoryDescription'] ?? '';
}
