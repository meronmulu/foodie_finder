import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/services/meal_api_service.dart';
import 'presentation/screens/home_screen.dart';
import 'bloc/meals/meal_bloc.dart';
import 'bloc/meals/meal_event.dart';
import 'bloc/meals/meal_state.dart';

void main() {
  runApp(
    BlocProvider(
      create: (context) => MealBloc(MealApiService()),
      child: const FoodieFinderApp(),
    ),
  );
}

class FoodieFinderApp extends StatelessWidget {
  const FoodieFinderApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Foodie Finder',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(),
    );
  }
}
