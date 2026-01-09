import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/supabase_config.dart';
import '../models/recipe.dart';

class RecipeService {
  final Map<String, String> _headers = {
    'apikey': SupabaseConfig.anonKey,
    'Authorization': 'Bearer ${SupabaseConfig.anonKey}',
    'Content-Type': 'application/json',
    'Prefer': 'return=representation',
  };

  // GET all recipes
  Future<List<Recipe>> getRecipes() async {
    try {
      final response = await http.get(
        Uri.parse('${SupabaseConfig.recipesEndpoint}?select=*'),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Recipe.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load recipes: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load recipes: $e');
    }
  }

  // GET recipes by category
  Future<List<Recipe>> getRecipesByCategory(String category) async {
    try {
      final encodedCategory = Uri.encodeComponent(category);
      final response = await http.get(
        Uri.parse(
          '${SupabaseConfig.recipesEndpoint}?select=*&category=eq.$encodedCategory',
        ),
        headers: _headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Recipe.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load recipes: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load recipes: $e');
    }
  }

  // POST add new recipe
  Future<Recipe> addRecipe(Recipe recipe) async {
    try {
      final response = await http.post(
        Uri.parse(SupabaseConfig.recipesEndpoint),
        headers: _headers,
        body: json.encode(recipe.toJson()),
      );

      if (response.statusCode == 201) {
        final List<dynamic> data = json.decode(response.body);
        return Recipe.fromJson(data.first);
      } else {
        throw Exception('Failed to add recipe: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to add recipe: $e');
    }
  }

  // PATCH update recipe note
  Future<Recipe> updateRecipeNote(int id, String note) async {
    try {
      final response = await http.patch(
        Uri.parse('${SupabaseConfig.recipesEndpoint}?id=eq.$id'),
        headers: _headers,
        body: json.encode({'note': note}),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return Recipe.fromJson(data.first);
      } else {
        throw Exception('Failed to update recipe: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to update recipe: $e');
    }
  }

  // Get count by category for dashboard stats
  Future<Map<String, int>> getCategoryStats() async {
    try {
      final recipes = await getRecipes();
      final stats = <String, int>{
        'Total Resep': recipes.length,
        'Sarapan': 0,
        'Makan Siang': 0,
        'Makan Malam': 0,
        'Dessert': 0,
      };

      for (final recipe in recipes) {
        if (stats.containsKey(recipe.category)) {
          stats[recipe.category] = stats[recipe.category]! + 1;
        }
      }

      return stats;
    } catch (e) {
      throw Exception('Failed to get stats: $e');
    }
  }
}
