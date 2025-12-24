import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:karma_health_app/core/theme/theme.dart'; // Import the theme
import 'package:karma_health_app/services/auth_service.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        backgroundColor: AppTheme.primary, // Use primary color from theme
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0), // Add padding for better spacing
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Placeholder for Figma-inspired logo/welcome message
              Icon(Icons.health_and_safety, size: 80, color: AppTheme.primary), // Placeholder for logo
              const SizedBox(height: 20),
              Text('Karma Health+', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppTheme.primary)), // Large title
              const SizedBox(height: 10),
              Text('Welcome back', style: TextStyle(fontSize: 16, color: Colors.grey)), // Subtitle
              const SizedBox(height: 40),
              _buildDebugButton(ref, 'Mock User', 'FITNESS_USER', '"DEV_TOKEN_FITNESS"'),
              _buildDebugButton(ref, 'Mock Patient', 'PATIENT', '"DEV_TOKEN_PATIENT"'),
              _buildDebugButton(ref, 'Mock Doctor', 'DOCTOR', '"DEV_TOKEN_DOCTOR"'),
              _buildDebugButton(ref, 'Mock Admin', 'SUPER_ADMIN', '"DEV_TOKEN_ADMIN"'),
              const Spacer(), // Push buttons to the bottom
              TextButton(
                onPressed: () { /* Handle forgot password */ },
                child: const Text('Forgot Password?'),
              ),
              const SizedBox(height: 10), // Spacing for the last button
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDebugButton(WidgetRef ref, String text, String role, String token) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 32.0),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(double.infinity, 50),
          side: BorderSide(color: AppTheme.primary), // Use primary color for border
          foregroundColor: AppTheme.primary, // Use primary color for text
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10), // Rounded corners
          ),
        ),
        // The UI now just calls the state management function.
        onPressed: () => ref.read(authServiceProvider).loginAs(role, token),
        child: Text(text, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}
