import 'package:flutter/material.dart';
import 'package:meal_app/models/meal.dart';

class MealDetailScreen extends StatelessWidget {
  const MealDetailScreen({super.key, required this.meal});

  final Meal meal;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          meal.title,
          style: const TextStyle(color: Colors.white), // warna judul AppBar
        ),
        backgroundColor: Colors.teal, // ganti warna AppBar sesuai selera
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              meal.imageUrl,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 16),

            // Ingredients Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Ingredients",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.teal, // ganti warna header Ingredients
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),

            // Ingredients List
            ...meal.ingredients.map(
              (ingredient) => Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Text(
                  "• $ingredient",
                  style: const TextStyle(
                    color: Color.fromARGB(221, 255, 255, 255), // warna teks ingredients
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Steps Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Steps",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.teal, // ganti warna header Steps
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),

            // Steps List
            ...meal.steps.asMap().entries.map(
              (e) => Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Text(
                  "${e.key + 1}. ${e.value}",
                  style: const TextStyle(
                    color: Color.fromARGB(221, 255, 255, 255), // warna teks steps
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
