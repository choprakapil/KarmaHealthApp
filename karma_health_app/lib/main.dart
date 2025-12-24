import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:karma_health_app/core/router.dart';
import 'package:karma_health_app/core/theme/theme.dart';
import 'package:karma_health_app/services/auth_service.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    // This listener is the key to the fix. It watches the auth state and
    // navigates imperatively when the state changes.
    ref.listen(authProvider, (previous, next) {
      final router = ref.read(routerProvider);
      // User logged in
      if (next != null) {
        switch (next) {
          case 'FITNESS_USER':
            router.go('/fitness');
            break;
          case 'PATIENT':
            router.go('/patient');
            break;
          case 'DOCTOR':
            router.go('/doctor');
            break;
        }
      }
      // User logged out
      else {
        router.go('/');
      }
    });

    return MaterialApp.router(
      routerConfig: router,
      theme: AppTheme.theme,
      title: 'Karma Health',
    );
  }
}
