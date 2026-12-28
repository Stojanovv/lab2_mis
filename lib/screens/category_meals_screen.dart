import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../models/meal_preview.dart';
import '../services/meal_api.dart';
import '../widgets/async_view.dart';
import '../widgets/meal_tile.dart';
import '../widgets/search_box.dart';
import 'recipe_details_screen.dart';

class CategoryMealsScreen extends StatefulWidget {
  final String category;

  const CategoryMealsScreen({super.key, required this.category});

  @override
  State<CategoryMealsScreen> createState() => _CategoryMealsScreenState();
}

class _CategoryMealsScreenState extends State<CategoryMealsScreen> {
  late Future<List<MealPreview>> _meals = _request();
  String _text = '';
  Timer? _timer;

  Future<List<MealPreview>> _request() {
    return _text.isEmpty
        ? MealApi.mealsIn(widget.category)
        : MealApi.search(_text, category: widget.category);
  }

  void _reload() {
    setState(() {
      _meals = _request();
    });
  }

  // чека половина секунда по последната буква, па дури тогаш го повикува API-то
  void _onSearch(String text) {
    _text = text.trim();
    _timer?.cancel();
    _timer = Timer(const Duration(milliseconds: 500), _reload);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget _grid(List<MealPreview> meals) {
    if (meals.isEmpty) {
      return const Center(child: Text('Нема такво јадење во оваа категорија'));
    }

    return GridView.extent(
      maxCrossAxisExtent: 280,
      padding: const EdgeInsets.all(16),
      mainAxisSpacing: 14,
      crossAxisSpacing: 14,
      children: [
        for (final meal in meals)
          MealTile(
            meal: meal,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => RecipeDetailsScreen(mealId: meal.id)),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: Column(
        children: [
          SearchBox(label: 'Барај во ${widget.category}', onChanged: _onSearch),
          Expanded(
            child: AsyncView(future: _meals, onRetry: _reload, builder: _grid),
          ),
        ],
      ),
    );
  }
}
