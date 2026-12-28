import 'package:material_ui/material_ui.dart';
import '../models/meal_preview.dart';

class MealTile extends StatelessWidget {
  final MealPreview meal;
  final VoidCallback onTap;

  const MealTile({super.key, required this.meal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: GestureDetector(
        onTap: onTap,
        child: GridTile(
          footer: GridTileBar(
            backgroundColor: Colors.black54,
            title: Text(meal.title, textAlign: TextAlign.center),
          ),
          child: Image.network(
            meal.thumbnail,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const Icon(Icons.fastfood, size: 48),
          ),
        ),
      ),
    );
  }
}
