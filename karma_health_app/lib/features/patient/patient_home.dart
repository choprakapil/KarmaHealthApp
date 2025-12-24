import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:karma_health_app/core/theme/theme.dart';
import 'package:karma_health_app/core/widgets/glass_card.dart';
import 'package:karma_health_app/services/auth_service.dart';

class PatientHome extends ConsumerWidget {
  const PatientHome({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Patient Dashboard'),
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
        padding: const EdgeInsets.all(16.0),
        children: [
          // Medical Records Section
          const Text('My Medical Records', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primary)),
          const SizedBox(height: 15),
          ...List.generate(3, (index) => _buildRecordItem(index)).animate(interval: 200.ms).fadeIn(duration: 300.ms).slide(begin: const Offset(0, 0.2)),
          const SizedBox(height: 30),

          // Medicine Orders Section
          const Text('Medicine Orders', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primary)),
          const SizedBox(height: 15),
          SizedBox(
            height: 160, // Height for order cards
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              itemBuilder: (context, index) => _buildOrderItem(context, index),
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
            onPressed: () {
              // TODO: Implement actual chat functionality, possibly navigate to a new screen
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Chat feature not yet implemented')));
            },
            child: const Text('Chat with Doctor', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 20), // Spacing at the bottom
        ],
      ),
    );
  }

  // Builds a single medical record list item using GlassCard
  Widget _buildRecordItem(int index) {
    return GlassCard(
      child: ListTile(
        leading: Icon(Icons.description, color: AppTheme.primary), // Themed icon
        title: Text('Medical Record ${index + 1}', style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text('Date: Jan 1, 2023 | Dr. Smith'),
        trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey[400]), // Indicator for tappable item
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), // Padding for ListTile
        onTap: () { /* TODO: Navigate to record details */ },
      ),
    );
  }

  // Builds a single medicine order card for horizontal scrolling
  Widget _buildOrderItem(BuildContext context, int index) {
    return Card(
      margin: const EdgeInsets.only(right: 16.0), // Margin for horizontal spacing
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SizedBox(
        width: 200, // Width for order cards
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween, // Distribute space
            children: [
              Column( // Order details
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Order #123${index+1}', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primary)),
                  const SizedBox(height: 5),
                  Text('Medicine Name XYZ', style: TextStyle(color: Colors.grey[700])),
                  const SizedBox(height: 5),
                  Text('Status: Delivered', style: TextStyle(fontStyle: FontStyle.italic, color: Colors.green.shade700)),
                ],
              ),
              Align(
                alignment: Alignment.bottomRight, // Align button to bottom right
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppTheme.primary), 
                    foregroundColor: AppTheme.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  onPressed: () { /* TODO: View Order Details */ },
                  child: const Text('View Details'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
