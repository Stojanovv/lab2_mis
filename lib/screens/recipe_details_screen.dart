import 'package:material_ui/material_ui.dart';
import '../models/meal_details.dart';
import '../services/meal_api.dart';
import '../widgets/async_view.dart';
import '../widgets/recipe_view.dart';

class RecipeDetailsScreen extends StatefulWidget {
  final String mealId;

  const RecipeDetailsScreen({super.key, required this.mealId});

  @override
  State<RecipeDetailsScreen> createState() => _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {
  late Future<MealDetails> _meal = MealApi.details(widget.mealId);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Детали за рецептот')),
      body: AsyncView(
        future: _meal,
        onRetry: () => setState(() {
          _meal = MealApi.details(widget.mealId);
        }),
        builder: (meal) => RecipeView(meal: meal),
      ),
    );
  }
}
