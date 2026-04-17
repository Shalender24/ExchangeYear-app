import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  ApiConstants._();

  // ── Loaded from .env file ──
  static String get baseUrl => dotenv.get('API_BASE_URL', fallback: 'http://localhost:8000/api');
  static String get wsUrl   => dotenv.get('API_WS_URL', fallback: 'ws://localhost:8000');

  // Auth
  static const String register      = '/auth/register';
  static const String login         = '/auth/login';
  static const String logout        = '/auth/logout';
  static const String me            = '/auth/me';
  static const String verify        = '/auth/verify';
  static const String updateFcmToken = '/auth/fcm-token';

  // Agencies
  static const String agencies      = '/agencies';

  // Letters
  static const String letters       = '/letters';

  // Strips
  static const String strips        = '/strips';
  static const String slideshow     = '/strips/slideshow';

  // Connections
  static const String connections        = '/connections';
  static const String connectionRequests = '/connections/requests';
  static const String suggestions        = '/users/suggestions';

  // Notifications
  static const String notifications    = '/notifications';
  static const String notificationsRead = '/notifications/read';

  // Mentor
  static const String mentors        = '/mentors';
  static const String mentorSessions = '/mentor-sessions';
}
