class ApiConfig {
  // Base URL for the Backend API
  static const String baseUrl = 'https://api.your-backend.com/v1';

  // Endpoints
  static const String login = '/auth/login';
  static const String employees = '/employees';
  static const String complaints = '/complaints';
  static const String attendance = '/attendance';

  // Headers
  static Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}
