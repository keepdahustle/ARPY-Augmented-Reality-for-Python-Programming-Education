class AppConstants {
  // API Configuration (for future backend integration)
  static const String baseUrl = 'https://api.arpy.com/v1';
  static const String apiKey = 'your_api_key_here';
  
  // Endpoints
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String quizzesEndpoint = '/quizzes';
  static const String projectsEndpoint = '/projects';
  static const String userEndpoint = '/user';
  
  // Local Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userDataKey = 'user_data';
  static const String quizProgressKey = 'quiz_progress';
  static const String projectProgressKey = 'project_progress';
  
  // App Configuration
  static const String appName = 'ARPY';
  static const String appVersion = '1.0.0';
  static const String supportEmail = 'support@arpy.com';
  
  // External Links
  static const String shopUrl = 'https://linktr.ee/ARPY_Shop';
  static const String privacyPolicyUrl = 'https://arpy.com/privacy';
  static const String termsOfServiceUrl = 'https://arpy.com/terms';
  
  // AR Configuration
  static const List<String> supportedARMaterials = [
    'integer',
    'float',
    'string',
    'boolean',
    'set',
    'dictionary',
  ];
  
  // Quiz Configuration
  static const int maxQuizAttempts = 3;
  static const int passingScore = 3; // out of 5
  static const int quizTimeLimit = 300; // 5 minutes in seconds
  
  // Project Configuration
  static const List<String> supportedFileTypes = [
    'py',
    'txt',
    'md',
  ];
  static const int maxFileSize = 5 * 1024 * 1024; // 5MB
}
