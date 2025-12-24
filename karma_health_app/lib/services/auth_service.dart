import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:karma_health_app/core/constants/api_constants.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io';

final authServiceProvider = Provider((ref) => AuthService(ref));

class AuthService {
  final Ref _ref;
  AuthService(this._ref);

  // This function ONLY manages the auth state. It does NOT navigate.
  Future<void> loginAs(String role, String token) async {
    // 1. Save the mock token locally.
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);

    // 2. Attempt to sync with the backend, but do not block the UI.
    try {
      await http.post(
        Uri.parse(ApiConstants.syncUser),
        headers: {'Authorization': token, 'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 2));
      print('[AuthService] Backend sync successful.');

      // 2b. Log the login event (fire and forget)
      _logLoginEvent(token);

    } catch (e) {
      print('[AuthService] Backend sync failed (this is okay for mock login): $e');
    }

    // 3. Update the app's authentication state. The router will see this change.
    _ref.read(authProvider.notifier).state = role;
  }

  // New private method to handle logging
  Future<void> _logLoginEvent(String token) async {
    try {
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      String userAgent;
      if (Platform.isAndroid) {
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        userAgent = 'Android ${androidInfo.version.release} (${androidInfo.model})';
      } else if (Platform.isIOS) {
        IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
        userAgent = 'iOS ${iosInfo.systemVersion} (${iosInfo.utsname.machine})';
      } else {
        userAgent = 'Unknown Platform';
      }

      await http.post(
        Uri.parse('${ApiConstants.baseUrl}/auth/log-login'),
        headers: {'Authorization': token, 'Content-Type': 'application/json'},
        body: {
          'ip_address': '127.0.0.1', // Mock IP, real IP would be harder to get client-side
          'user_agent': userAgent,
        },
      );
    } catch (e) {
      print('[AuthService] Failed to record login event: $e');
    }
  }

  // Clears the auth state. The router will see this and redirect to login.
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    _ref.read(authProvider.notifier).state = null;
  }
}

// The single source of truth for the user's authentication state.
final authProvider = StateProvider<String?>((ref) => null);
