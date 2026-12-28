import 'ingredient.dart';

class MealDetails {
  final String title;
  final String thumbnail;
  final String category;
  final String origin;
  final String? videoUrl;
  final List<String> steps;
  final List<Ingredient> ingredients;

  const MealDetails({
    required this.title,
    required this.thumbnail,
    required this.category,
    required this.origin,
    required this.videoUrl,
    required this.steps,
    required this.ingredients,
  });

  factory MealDetails.fromMap(Map<String, dynamic> map) {
    final String video = map['strYoutube'] ?? '';

    return MealDetails(
      title: map['strMeal'] ?? '',
      thumbnail: map['strMealThumb'] ?? '',
      category: map['strCategory'] ?? '',
      origin: map['strArea'] ?? '',
      videoUrl: video.isEmpty ? null : video,
      steps: _readSteps(map['strInstructions'] ?? ''),
      ingredients: _readIngredients(map),
    );
  }

  // секој ред од инструкциите е посебен чекор, без редовите како "STEP 1"
  static List<String> _readSteps(String text) {
    final onlyNumber = RegExp(r'^(step\s*)?\d+[.:)]?$', caseSensitive: false);

    return text
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty && !onlyNumber.hasMatch(line))
        .map((line) => line.replaceFirst(RegExp(r'^\d+[.)]\s+'), ''))
        .toList();
  }

  static List<Ingredient> _readIngredients(Map<String, dynamic> map) {
    final result = <Ingredient>[];
    for (var i = 1; i <= 20; i++) {
      final String name = (map['strIngredient$i'] ?? '').trim();
      if (name.isEmpty) continue;
      result.add(Ingredient(name: name, quantity: (map['strMeasure$i'] ?? '').trim()));
    }
    return result;
  }
}
