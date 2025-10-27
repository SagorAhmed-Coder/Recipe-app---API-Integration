import 'dart:convert';
import 'dart:js_interop';

import 'package:http/http.dart' as http;
import 'package:recipe_app/recipe_model/recipe_model.dart';


class Recipies{

  List<Recipes> recipes = [];

  Future recipeItems()async{
    final response = await http.get(Uri.parse("https://dummyjson.com/recipes"));

    if(response.statusCode == 200){
      final data= jsonDecode(response.body);
      RecipeModel model = RecipeModel.fromJson(data);
      recipes = model.recipes ?? [];
    }

  }
}
