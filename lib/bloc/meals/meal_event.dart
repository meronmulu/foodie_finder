import 'package:equatable/equatable.dart';

abstract class MealEvent extends Equatable {
  const MealEvent();

  @override
  List<Object?> get props => [];
}

// 🔍 Event 1: Search meals by name
class SearchMealsEvent extends MealEvent {
  final String query;

  const SearchMealsEvent(this.query);

  @override
  List<Object?> get props => [query];
}

// 🎲 Event 2: Get a random meal
class GetRandomMealEvent extends MealEvent {}
