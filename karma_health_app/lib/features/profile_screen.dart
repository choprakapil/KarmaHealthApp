import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:karma_health_app/core/theme/theme.dart';
import 'package:karma_health_app/core/widgets/glass_card.dart';
import 'package:karma_health_app/services/auth_service.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock user data - in a real app, this would come from the backend or auth state
    final currentUser = ref.watch(authProvider);
    String role = currentUser ?? 'Guest';
    String name = 'User Name';
    String email = 'user@example.com';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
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
          // Profile Header Section
          Center(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: AppTheme.accent, // Themed avatar
                  child: Icon(Icons.person, size: 60, color: Colors.black), // Themed icon
                ),
                const SizedBox(height: 15),
                Text(name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primary)),
                const SizedBox(height: 5),
                Text(role, style: TextStyle(fontSize: 16, color: Colors.grey[600])),
                const SizedBox(height: 5), // Small spacing
                Text(email, style: TextStyle(fontSize: 14, color: Colors.grey[500])),
              ],
            ),
          ),
          const SizedBox(height: 30), // Section separator

          // User Details Section (Example: Fitness User Specific Info)
          if (role == 'FITNESS_USER') ...[
            const Text('Fitness Details', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.primary)),
            const SizedBox(height: 15),
            _buildDetailItem('Goals', 'Weight Loss, Muscle Gain'),
            _buildDetailItem('Activity Level', 'Moderate'),
            const SizedBox(height: 30), 
          ],

          // User Details Section (Example: Patient Specific Info)
          if (role == 'PATIENT') ...[
            const Text('Patient Information', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.primary)),
            const SizedBox(height: 15),
            _buildDetailItem('Medical ID', 'PID-7890'),
            _buildDetailItem('Last Visit', 'Jan 15, 2023'),
            const SizedBox(height: 30), 
          ],

          // User Details Section (Example: Doctor Specific Info)
          if (role == 'DOCTOR') ...[
            const Text('Doctor Information', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppTheme.primary)),
            const SizedBox(height: 15),
            _buildDetailItem('License No.', 'LIC-12345'),
            _buildDetailItem('Specialization', 'Cardiology'),
            const SizedBox(height: 30), 
          ],
          
          // Common action button (Example: Edit Profile)
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.accent, // Gold accent color
              foregroundColor: Colors.black, 
              minimumSize: const Size(double.infinity, 55), 
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () { /* TODO: Implement Edit Profile */ },
            child: const Text('Edit Profile', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // Helper widget to build detail items in a consistent GlassCard style
  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0), // Spacing between items
      child: GlassCard(
        child: ListTile(
          title: Text(label, style: TextStyle(fontWeight: FontWeight.w500, color: AppTheme.primary)),
          subtitle: Text(value, style: TextStyle(color: Colors.grey[700])),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        ),
      ),
    );
  }
}
