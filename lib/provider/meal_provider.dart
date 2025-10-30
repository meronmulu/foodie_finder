import 'package:flutter/material.dart';
import 'package:foodie_finder/data/models/meal_model.dart';
import '../data/services/meal_api_service.dart';

class MealProvider extends ChangeNotifier {
  final MealApiService _apiService = MealApiService();

  bool isLoading = false;
  List<MealModel> meals = [];
  MealModel? randomMeal;

  Future<void> searchMeals(String query) async {
    isLoading = true;
    notifyListeners();

    final response = await _apiService.getMealsByName(query);
    final data = response.data['meals'];
    meals = data != null ? MealModel.fromList(data) : [];

    isLoading = false;
    notifyListeners();
  }

  Future<void> getRandomMeal() async {
    final response = await _apiService.getRandomMeal();
    final data = response.data['meals'][0];
    randomMeal = MealModel.fromJson(data);
    notifyListeners();
  }
}
