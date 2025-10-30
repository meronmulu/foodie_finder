import '../../domain/entities/meal_entities.dart';

class MealModel extends MealEntity {
  MealModel({
    required super.id,
    required super.name,
    required super.category,
    required super.area,
    required super.instructions,
    required super.thumbnail,
    super.youtube,
  });

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id: json['idMeal'],
      name: json['strMeal'],
      category: json['strCategory'] ?? '',
      area: json['strArea'] ?? '',
      instructions: json['strInstructions'] ?? '',
      thumbnail: json['strMealThumb'] ?? '',
      youtube: json['strYoutube'],
    );
  }

  static List<MealModel> fromList(List<dynamic> jsonList) {
    return jsonList.map((json) => MealModel.fromJson(json)).toList();
  }
}
