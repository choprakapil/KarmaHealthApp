import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:karma_health_app/core/theme/theme.dart';
import 'package:karma_health_app/core/widgets/glass_card.dart';
import 'package:karma_health_app/services/auth_service.dart';

class DoctorHome extends ConsumerWidget {
  const DoctorHome({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctor Dashboard'),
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
          const Text('Patient Queue', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primary)),
          const SizedBox(height: 15),
          // Animated list of patient queue items
          ...List.generate(8, (index) => _buildPatientQueueItem(index)).animate(interval: 200.ms).fadeIn(duration: 300.ms).slide(begin: const Offset(0, 0.2)),
          const SizedBox(height: 30), // Spacing before the action button
          // Prescription Form CTA
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accent, // Gold accent color
              foregroundColor: Colors.black, // Dark text for contrast
              minimumSize: const Size(double.infinity, 55), // Larger button
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              // TODO: Navigate to prescription form or show modal
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Prescription form functionality not yet implemented')));
            },
            child: const Text('Manage Prescriptions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 20), // Spacing at the bottom
        ],
      ),
    );
  }

  // Builds a single patient queue list item using GlassCard
  Widget _buildPatientQueueItem(int index) {
    return GlassCard(
      child: ListTile(
        leading: const CircleAvatar( // Patient avatar
          backgroundColor: AppTheme.accent, // Themed avatar background
          child: Icon(Icons.person, color: Colors.black), // Icon color
        ),
        title: Text('Patient Name ${index + 1}', style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text('Awaiting consultation', style: TextStyle(fontStyle: FontStyle.italic)),
        trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey[400]), // Indicator for tappable item
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), // Padding for ListTile
        onTap: () { /* TODO: Navigate to patient details or prescription form */ },
      ),
    );
  }
}
