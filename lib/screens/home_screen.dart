import 'package:material_ui/material_ui.dart';
import '../models/food_category.dart';
import '../services/meal_api.dart';
import '../widgets/async_view.dart';
import '../widgets/category_tile.dart';
import '../widgets/search_box.dart';
import 'category_meals_screen.dart';
import 'random_recipe_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<List<FoodCategory>> _categories = MealApi.categories();
  String _filter = '';

  void _open(Widget screen) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));
  }

  Widget _grid(List<FoodCategory> all) {
    final visible = all.where((c) => c.title.toLowerCase().contains(_filter)).toList();
    if (visible.isEmpty) {
      return const Center(child: Text('Нема категорија со тоа име'));
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 420,
        mainAxisExtent: 270,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      ),
      itemCount: visible.length,
      itemBuilder: (_, i) => CategoryTile(
        category: visible[i],
        onTap: () => _open(CategoryMealsScreen(category: visible[i].title)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Моја кујна'),
        actions: [
          TextButton.icon(
            onPressed: () => _open(const RandomRecipeScreen()),
            icon: const Icon(Icons.casino),
            label: const Text('Рецепт на денот'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          SearchBox(
            label: 'Која категорија ја бараш?',
            onChanged: (text) => setState(() => _filter = text.trim().toLowerCase()),
          ),
          Expanded(
            child: AsyncView(
              future: _categories,
              onRetry: () => setState(() {
                _categories = MealApi.categories();
              }),
              builder: _grid,
            ),
          ),
        ],
      ),
    );
  }
}
