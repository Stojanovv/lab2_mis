import 'package:material_ui/material_ui.dart';

/// Прикажува вчитување, грешка или содржина за даден Future.
class AsyncView<T> extends StatelessWidget {
  final Future<T> future;
  final VoidCallback onRetry;
  final Widget Function(T data) builder;

  const AsyncView({super.key, required this.future, required this.onRetry, required this.builder});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: TextButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Нешто тргна наопаку. Пробај пак'),
            ),
          );
        }
        return builder(snapshot.data as T);
      },
    );
  }
}
