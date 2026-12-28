import 'package:material_ui/material_ui.dart';
import 'screens/home_screen.dart';

void main() => runApp(const KitchenApp());

class KitchenApp extends StatelessWidget {
  const KitchenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Моја кујна',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        scaffoldBackgroundColor: const Color(0xFFFFF8F0),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFF8F0),
          foregroundColor: Color(0xFF4E342E),
          centerTitle: false,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
