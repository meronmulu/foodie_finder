import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/services/meal_api_service.dart';
import '../../data/models/meal_model.dart';
import 'meal_event.dart';
import 'meal_state.dart';

class MealBloc extends Bloc<MealEvent, MealState> {
  final MealApiService apiService;

  MealBloc(this.apiService) : super(MealInitial()) {
    // 🔍 Handle SearchMealsEvent
    on<SearchMealsEvent>((event, emit) async {
      emit(MealLoading());
      try {
        final response = await apiService.getMealsByName(event.query);
        final data = response.data['meals'];
        if (data != null) {
          final meals = MealModel.fromList(data);
          emit(MealLoaded(meals));
        } else {
          emit(const MealError('No meals found.'));
        }
      } catch (e) {
        emit(MealError(e.toString()));
      }
    });

    // 🎲 Handle GetRandomMealEvent
    on<GetRandomMealEvent>((event, emit) async {
      emit(MealLoading());
      try {
        final response = await apiService.getRandomMeal();
        final data = response.data['meals'][0];
        final meal = MealModel.fromJson(data);
        emit(RandomMealLoaded(meal));
      } catch (e) {
        emit(MealError(e.toString()));
      }
    });
  }
}
