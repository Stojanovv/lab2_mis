import 'package:material_ui/material_ui.dart';
import '../models/meal_details.dart';
import '../services/meal_api.dart';
import '../widgets/async_view.dart';
import '../widgets/recipe_view.dart';

class RandomRecipeScreen extends StatefulWidget {
  const RandomRecipeScreen({super.key});

  @override
  State<RandomRecipeScreen> createState() => _RandomRecipeScreenState();
}

class _RandomRecipeScreenState extends State<RandomRecipeScreen> {
  Future<MealDetails> _meal = MealApi.random();

  void _another() {
    setState(() {
      _meal = MealApi.random();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Рецепт на денот')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _another,
        icon: const Icon(Icons.casino),
        label: const Text('Друг рецепт'),
      ),
      body: AsyncView(
        future: _meal,
        onRetry: _another,
        builder: (meal) => RecipeView(meal: meal),
      ),
    );
  }
}
