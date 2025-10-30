import 'package:equatable/equatable.dart';
import '../../data/models/meal_model.dart';

abstract class MealState extends Equatable {
  const MealState();

  @override
  List<Object?> get props => [];
}

// 🕐 Initial / Empty
class MealInitial extends MealState {}

// 🔄 Loading
class MealLoading extends MealState {}

// ✅ Loaded successfully
class MealLoaded extends MealState {
  final List<MealModel> meals;
  const MealLoaded(this.meals);

  @override
  List<Object?> get props => [meals];
}

// 🎲 Random meal loaded
class RandomMealLoaded extends MealState {
  final MealModel meal;
  const RandomMealLoaded(this.meal);

  @override
  List<Object?> get props => [meal];
}

// ❌ Error
class MealError extends MealState {
  final String message;
  const MealError(this.message);

  @override
  List<Object?> get props => [message];
}
