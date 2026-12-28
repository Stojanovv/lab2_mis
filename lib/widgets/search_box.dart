import 'package:material_ui/material_ui.dart';

class SearchBox extends StatelessWidget {
  final String label;
  final ValueChanged<String> onChanged;

  const SearchBox({super.key, required this.label, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SearchBar(
        hintText: label,
        leading: const Icon(Icons.manage_search),
        elevation: const WidgetStatePropertyAll(1),
        onChanged: onChanged,
      ),
    );
  }
}
