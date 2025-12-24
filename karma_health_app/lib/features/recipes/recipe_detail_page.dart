import 'package:flutter/material.dart';
import 'package:karma_health_app/core/theme/theme.dart';
import 'package:karma_health_app/core/widgets/glass_card.dart';

class RecipeDetailPage extends StatelessWidget {
  final String recipeId;

  const RecipeDetailPage({super.key, required this.recipeId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Details'),
        backgroundColor: AppTheme.primary,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Hero(
              tag: 'recipe_image_0', // In a real app, this would be dynamic
              child: Image.network('https://via.placeholder.com/400x250', fit: BoxFit.cover),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('Recipe Name', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            ),
            const GlassCard(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ingredients', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text('\u2022 Ingredient 1'),
                    Text('\u2022 Ingredient 2'),
                    Text('\u2022 Ingredient 3'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const GlassCard(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Steps', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text('1. First step...'),
                    Text('2. Second step...'),
                    Text('3. Third step...'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
