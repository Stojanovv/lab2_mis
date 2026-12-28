import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/ingredient.dart';
import '../models/meal_details.dart';

class RecipeView extends StatelessWidget {
  final MealDetails meal;

  const RecipeView({super.key, required this.meal});

  Widget _ingredientTile(Ingredient ingredient) {
    return SizedBox(
      width: 110,
      child: Column(
        children: [
          CircleAvatar(
            radius: 34,
            backgroundColor: Colors.white,
            child: Image.network(
              ingredient.imageUrl,
              width: 46,
              height: 46,
              errorBuilder: (_, _, _) => const Icon(Icons.egg_alt),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            ingredient.name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Text(ingredient.quantity, textAlign: TextAlign.center),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final texts = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.network(
                  meal.thumbnail,
                  width: double.infinity,
                  height: 320,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) =>
                      const SizedBox(height: 320, child: Center(child: Icon(Icons.fastfood, size: 64))),
                ),
              ),
              const SizedBox(height: 16),
              Text(meal.title, style: texts.headlineMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  Chip(avatar: const Icon(Icons.category, size: 18), label: Text(meal.category)),
                  if (meal.origin.isNotEmpty)
                    Chip(avatar: const Icon(Icons.public, size: 18), label: Text(meal.origin)),
                ],
              ),
              if (meal.videoUrl != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: FilledButton.icon(
                    onPressed: () => launchUrl(Uri.parse(meal.videoUrl!)),
                    icon: const Icon(Icons.smart_display),
                    label: const Text('Гледај на YouTube'),
                  ),
                ),
              const SizedBox(height: 24),
              Text('Што ти треба', style: texts.titleLarge),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 16,
                children: meal.ingredients.map(_ingredientTile).toList(),
              ),
              const SizedBox(height: 24),
              Text('Подготовка', style: texts.titleLarge),
              for (final (index, step) in meal.steps.indexed)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  titleAlignment: ListTileTitleAlignment.top,
                  leading: CircleAvatar(radius: 15, child: Text('${index + 1}')),
                  title: Text(step, style: texts.bodyLarge),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
