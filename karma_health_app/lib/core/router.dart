import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:karma_health_app/features/doctor/doctor_home.dart';
import 'package:karma_health_app/features/fitness_user/fitness_home.dart';
import 'package:karma_health_app/features/login/login_screen.dart';
import 'package:karma_health_app/features/patient/patient_home.dart';
import 'package:karma_health_app/features/recipes/recipe_detail_page.dart';
import 'package:karma_health_app/services/auth_service.dart';

// This helper class is essential for GoRouter to react to state changes.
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

final routerProvider = Provider<GoRouter>((ref) {
  // The router now listens for state changes and rebuilds itself.
  final refreshListenable = GoRouterRefreshStream(ref.watch(authProvider.notifier).stream);

  return GoRouter(
    refreshListenable: refreshListenable,
    initialLocation: '/',
    debugLogDiagnostics: true,
    redirect: (BuildContext context, GoRouterState state) {
      // Read the latest auth state inside the redirect function.
      final authState = ref.read(authProvider);
      final loggedIn = authState != null;
      final onLoginPage = state.uri.toString() == '/';

      print('[GoRouter] Logged In: $loggedIn, On Login Page: $onLoginPage, Auth State: $authState');

      // CASE 1: User IS logged in, but is ON the login page.
      // This is the key logic that fires right after login.
      if (loggedIn && onLoginPage) {
        print('[GoRouter] Case 1: Redirecting to home screen.');
        switch (authState) {
          case 'FITNESS_USER': return '/fitness';
          case 'PATIENT': return '/patient';
          case 'DOCTOR': return '/doctor';
          default: return '/';
        }
      }

      // CASE 2: User is NOT logged in and tries to access a protected page.
      // This is the security guard. Send them back to login.
      if (!loggedIn && !onLoginPage) {
        print('[GoRouter] Case 2: Not logged in on protected page. Redirecting to login.');
        return '/';
      }

      // CASE 3: All other cases are valid (e.g., logged in on a protected page).
      // No redirect is needed.
      print('[GoRouter] Case 3: No redirect needed.');
      return null;
    },
    routes: [
      GoRoute(path: '/', name: 'login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/fitness', name: 'fitness', builder: (context, state) => const FitnessHome()),
      GoRoute(path: '/patient', name: 'patient', builder: (context, state) => const PatientHome()),
      GoRoute(path: '/doctor', name: 'doctor', builder: (context, state) => const DoctorHome()),
      GoRoute(path: '/recipe/:id', name: 'recipe', builder: (context, state) => RecipeDetailPage(recipeId: state.pathParameters['id']!)),
    ],
  );
});
