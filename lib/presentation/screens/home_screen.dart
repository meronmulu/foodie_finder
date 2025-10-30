import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foodie_finder/presentation/components/loading_widget.dart';
import 'package:foodie_finder/presentation/widgets/search_bar.dart';
import '../../bloc/meals/meal_bloc.dart';
import '../../bloc/meals/meal_event.dart';
import '../../bloc/meals/meal_state.dart';
import '../widgets/meal_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🍽️ Foodie Finder')),
      body: Column(
        children: [
          SearchBarWidget(
            onSearch: (query) {
              context.read<MealBloc>().add(SearchMealsEvent(query));
            },
          ),
          Expanded(
            child: BlocBuilder<MealBloc, MealState>(
              builder: (context, state) {
                if (state is MealLoading) {
                  return const LoadingWidget();
                } else if (state is MealLoaded) {
                  return GridView.builder(
                    padding: const EdgeInsets.all(10),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.8,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                    itemCount: state.meals.length,
                    itemBuilder: (context, index) =>
                        MealCard(meal: state.meals[index]),
                  );
                } else if (state is MealError) {
                  return Center(child: Text(state.message));
                } else {
                  return const Center(child: Text('Search for a meal 🍔'));
                }
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<MealBloc>().add(GetRandomMealEvent());
        },
        child: const Icon(Icons.shuffle),
      ),
    );
  }
}
