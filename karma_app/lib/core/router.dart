import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:karma_health_app/features/doctor/doctor_home.dart';
import 'package:karma_health_app/features/fitness_user/fitness_home.dart';
import 'package:karma_health_app/features/patient/patient_home.dart';
import 'package:karma_health_app/features/recipes/recipe_detail_page.dart';
import 'package:karma_health_app/services/auth_service.dart';
import 'package:karma_health_app/features/login/login_screen.dart';
import 'dart:async';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authProvider);

  return GoRouter(
    initialLocation: '/',
    // This listener automatically triggers the redirect when the auth state changes.
    refreshListenable: GoRouterRefreshStream(ref.watch(authProvider.notifier).stream),
    redirect: (BuildContext context, GoRouterState state) {
      final loggingIn = state.location == '/';
      final loggedIn = authState != null;

      // If the user is not logged in, they can only access the login page.
      if (!loggedIn) return loggingIn ? null : '/';

      // If the user is logged in and trying to go to the login page, redirect them home.
      if (loggingIn) {
        switch (authState) {
          case 'FITNESS_USER':
            return '/fitness';
          case 'PATIENT':
            return '/patient';
          case 'DOCTOR':
            return '/doctor';
          default:
            return '/'; // Fallback to login if role is unknown
        }
      }

      return null; // No redirect needed
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/fitness',
        builder: (context, state) => const FitnessHome(),
      ),
      GoRoute(
        path: '/patient',
        builder: (context, state) => const PatientHome(),
      ),
      GoRoute(
        path: '/doctor',
        builder: (context, state) => const DoctorHome(),
      ),
      GoRoute(
        path: '/recipe/:id',
        builder: (context, state) => RecipeDetailPage(recipeId: state.pathParameters['id']!),
      ),
    ],
  );
});

// A helper class to bridge Riverpod's stream with GoRouter's Listenable.
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
