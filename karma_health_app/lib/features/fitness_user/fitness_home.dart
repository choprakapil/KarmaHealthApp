import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:karma_health_app/core/theme/theme.dart';
import 'package:karma_health_app/core/widgets/glass_card.dart';
import 'package:karma_health_app/services/auth_service.dart';

class FitnessHome extends ConsumerWidget {
  const FitnessHome({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Karma Health'),
        backgroundColor: AppTheme.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () => ref.read(authServiceProvider).logout(),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0), // Consistent padding
        children: [
          const Text('Daily Routine', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primary)),
          const SizedBox(height: 15), // Spacing
          // Animated list of routine items
          ...List.generate(5, (index) => _buildRoutineItem(index)).animate(interval: 200.ms).fadeIn(duration: 300.ms).slide(begin: const Offset(0, 0.2)),
          const SizedBox(height: 30), // More spacing
          const Text('Ayurvedic Homely Recipes', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primary)),
          const SizedBox(height: 15),
          // Horizontal list of recipe cards
          SizedBox(
            height: 220, // Increased height for cards
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, index) => _buildRecipeCard(context, index),
            ),
          ),
          const SizedBox(height: 30), // Spacing before the action button
          // Chat with Doctor CTA
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accent, // Gold accent color
              foregroundColor: Colors.black, // Dark text for contrast
              minimumSize: const Size(double.infinity, 55), // Larger button
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () => _showPaywallDialog(context),
            child: const Text('Chat with a Doctor', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 20), // Spacing at the bottom
        ],
      ),
    );
  }

  Widget _buildRoutineItem(int index) {
    return GlassCard(
      child: ListTile(
        leading: Icon(Icons.health_and_safety, color: AppTheme.primary), // Themed icon
        title: Text('Routine Item ${index + 1}', style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text('Follow your daily health plan.'),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), // Padding for ListTile
      ),
    );
  }

  Widget _buildRecipeCard(BuildContext context, int index) {
    return GestureDetector(
      onTap: () => context.go('/recipe/123'), // Navigate to recipe detail
      child: Hero(
        tag: 'recipe_image_$index',
        child: Card(
          margin: const EdgeInsets.all(8.0),
          elevation: 4, // Subtle shadow for depth
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), // Rounded card
          child: SizedBox(
            width: 180, // Slightly wider card
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, // Align content to start
              children: [
                Expanded( // Takes available space
                  child: ClipRRect( // Clip image to rounded corners
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.network('https://via.placeholder.com/180x150', fit: BoxFit.cover),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    'Delicious Recipe Name ${index + 1}', 
                    style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primary),
                    maxLines: 1, // Prevent text overflow
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Paywall dialog styled with GlassCard and theme colors
  void _showPaywallDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)), // Rounded dialog
        title: Text('Upgrade to Premium', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.bold)),
        content: GlassCard(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Unlock Doctor Chat and more premium features by upgrading to a paid plan.',
              style: TextStyle(color: Colors.grey[700]),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accent, // Gold accent
              foregroundColor: Colors.black, 
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              // TODO: Implement upgrade logic
              Navigator.of(context).pop();
            },
            child: const Text('Upgrade Now'),
          ),
        ],
      ),
    );
  }
}
