import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';
import '../models/meal_detail.dart';

class MealApiService {
  static const String _baseUrl = 'www.themealdb.com';

  // 👉 Листа од категории
  static Future<List<Category>> fetchCategories() async {
    final uri = Uri.https(_baseUrl, '/api/json/v1/1/categories.php');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List categoriesJson = data['categories'];
      return categoriesJson.map((e) => Category.fromJson(e)).toList();
    } else {
      throw Exception('Не успеав да ги вчитам категориите');
    }
  }

  // 👉 Јадења по категорија
  static Future<List<Meal>> fetchMealsByCategory(String category) async {
    final uri = Uri.https(_baseUrl, '/api/json/v1/1/filter.php', {
      'c': category,
    });
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List mealsJson = data['meals'];
      return mealsJson.map((e) => Meal.fromJson(e)).toList();
    } else {
      throw Exception('Не успеав да ги вчитам јадењата');
    }
  }

  // 👉 Пребарување јадења по име (ќе го користиме кај search)
  static Future<List<Meal>> searchMeals(String query) async {
    final uri = Uri.https(_baseUrl, '/api/json/v1/1/search.php', {
      's': query,
    });
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List? mealsJson = data['meals'];
      if (mealsJson == null) return [];
      return mealsJson.map((e) => Meal.fromJson(e)).toList();
    } else {
      throw Exception('Не успеав да пребарам јадења');
    }
  }

  // 👉 Детален рецепт по ID
  static Future<MealDetail> fetchMealDetail(String id) async {
    final uri = Uri.https(_baseUrl, '/api/json/v1/1/lookup.php', {
      'i': id,
    });
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List mealsJson = data['meals'];
      return MealDetail.fromJson(mealsJson.first);
    } else {
      throw Exception('Не успеав да го вчитам рецептот');
    }
  }

  // 👉 Random рецепт
  static Future<MealDetail> fetchRandomMeal() async {
    final uri = Uri.https(_baseUrl, '/api/json/v1/1/random.php');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List mealsJson = data['meals'];
      return MealDetail.fromJson(mealsJson.first);
    } else {
      throw Exception('Не успеав да вчитам рандом рецепт');
    }
  }
}
