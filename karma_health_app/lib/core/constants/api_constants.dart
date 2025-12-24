import 'dart:io';

class ApiConstants {
  static String baseUrl = Platform.isAndroid
      ? 'http://10.0.2.2:3000'
      : 'http://localhost:3000';

  static String syncUser = '$baseUrl/auth/sync';
}
