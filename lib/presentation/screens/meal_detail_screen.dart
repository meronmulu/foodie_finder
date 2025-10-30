import 'package:flutter/material.dart';
import 'package:foodie_finder/data/models/meal_model.dart';

class MealDetailScreen extends StatelessWidget {
  const MealDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final MealModel meal =
        ModalRoute.of(context)!.settings.arguments as MealModel;

    return Scaffold(
      appBar: AppBar(title: Text(meal.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(meal.thumbnail),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                meal.instructions,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            if (meal.youtube != null)
              ElevatedButton.icon(
                icon: const Icon(Icons.video_library),
                label: const Text('Watch on YouTube'),
                onPressed: () {},
              ),
          ],
        ),
      ),
    );
  }
}
