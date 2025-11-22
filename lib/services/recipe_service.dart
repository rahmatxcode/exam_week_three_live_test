import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/recipe.dart';

class RecipeService {
  Future<List<Recipe>> loadLocalRecipes() async {
    final String jsonData = await rootBundle.loadString('assets/recipes.json');
    final List<dynamic> data = json.decode(jsonData);

    return data.map((recipe) => Recipe.fromJson(recipe)).toList();
  }
}
