class Ingredient {
  final String name;
  final String quantity;

  const Ingredient({required this.name, required this.quantity});

  String get imageUrl {
    final file = name.toLowerCase().replaceAll(' ', '_');
    return 'https://www.themealdb.com/images/ingredients/${Uri.encodeComponent(file)}-small.png';
  }
}
