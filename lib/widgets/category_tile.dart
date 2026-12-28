import 'package:material_ui/material_ui.dart';
import '../models/food_category.dart';

class CategoryTile extends StatelessWidget {
  final FoodCategory category;
  final VoidCallback onTap;

  const CategoryTile({super.key, required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final texts = Theme.of(context).textTheme;

    return Card(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                color: Colors.orange.shade100,
                padding: const EdgeInsets.all(12),
                child: Image.network(
                  category.thumbnail,
                  errorBuilder: (_, _, _) => const Icon(Icons.fastfood, size: 48),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(category.title, style: texts.titleLarge),
                  const SizedBox(height: 4),
                  Text(
                    category.about.replaceAll(RegExp(r'\s+'), ' '),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: texts.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
