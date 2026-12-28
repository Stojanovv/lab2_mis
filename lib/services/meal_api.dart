import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/food_category.dart';
import '../models/meal_details.dart';
import '../models/meal_preview.dart';

class MealApi {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  static Future<List<Map<String, dynamic>>> _load(String path, {String key = 'meals'}) async {
    final response = await http.get(Uri.parse('$_baseUrl/$path'));
    if (response.statusCode != 200) {
      throw Exception('Серверот врати статус ${response.statusCode}');
    }
    // кога нема резултати, API-то враќа null
    final List items = jsonDecode(response.body)[key] ?? [];
    return items.cast<Map<String, dynamic>>();
  }

  static Future<List<FoodCategory>> categories() async {
    final items = await _load('categories.php', key: 'categories');
    return items.map(FoodCategory.fromMap).toList();
  }

  static Future<List<MealPreview>> mealsIn(String category) async {
    final items = await _load('filter.php?c=${Uri.encodeQueryComponent(category)}');
    return items.map(MealPreview.fromMap).toList();
  }

  static Future<List<MealPreview>> search(String text, {required String category}) async {
    final items = await _load('search.php?s=${Uri.encodeQueryComponent(text)}');
    items.removeWhere((item) => item['strCategory'] != category);
    return items.map(MealPreview.fromMap).toList();
  }

  static Future<MealDetails> details(String id) async {
    final items = await _load('lookup.php?i=$id');
    return MealDetails.fromMap(items.first);
  }

  static Future<MealDetails> random() async {
    final items = await _load('random.php');
    return MealDetails.fromMap(items.first);
  }
}
