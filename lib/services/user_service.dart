class UserService {
  // Service for handling user-related operations
  
  // Method for user authentication (for future backend integration)
  static Future<Map<String, dynamic>?> login({
    required String emailOrUsername,
    required String password,
  }) async {
    // TODO: Implement API call for user login
    await Future.delayed(const Duration(milliseconds: 1000));
    
    // Mock authentication logic
    if (emailOrUsername.isNotEmpty && password.length >= 8) {
      return {
        'user_id': 'user_123',
        'username': 'mthanstysa',
        'full_name': 'Metha Anastasya',
        'email': 'methaanastasya@gmail.com',
        'school': 'Telkom University Jakarta',
        'token': 'mock_jwt_token_here',
      };
    }
    
    return null; // Login failed
  }

  // Method for user registration (for future backend integration)
  static Future<Map<String, dynamic>?> register({
    required String username,
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    // TODO: Implement API call for user registration
    await Future.delayed(const Duration(milliseconds: 1200));
    
    // Mock registration logic
    if (password == confirmPassword && password.length >= 8) {
      return {
        'user_id': 'user_new_123',
        'username': username,
        'email': email,
        'message': 'Registration successful',
      };
    }
    
    return null; // Registration failed
  }

  // Method to update user profile (for future backend integration)
  static Future<bool> updateProfile({
    required String userId,
    required String username,
    required String fullName,
    required String email,
    required String school,
  }) async {
    // TODO: Implement API call to update user profile
    await Future.delayed(const Duration(milliseconds: 800));
    
    final profileData = {
      'user_id': userId,
      'username': username,
      'full_name': fullName,
      'email': email,
      'school': school,
      'updated_at': DateTime.now().toIso8601String(),
    };
    
    print('Profile updated: $profileData');
    return true;
  }

  // Method to get user statistics (for future backend integration)
  static Future<Map<String, int>> getUserStats(String userId) async {
    // TODO: Implement API call to get user statistics
    await Future.delayed(const Duration(milliseconds: 400));
    
    // Mock statistics
    return {
      'completed_quizzes': 10,
      'completed_projects': 4,
      'total_score': 85,
      'streak_days': 7,
    };
  }

  // Method to upload profile picture (for future backend integration)
  static Future<String?> uploadProfilePicture({
    required String userId,
    required String imagePath,
  }) async {
    // TODO: Implement API call to upload profile picture
    await Future.delayed(const Duration(milliseconds: 2000));
    
    // Mock upload - return URL of uploaded image
    return 'https://api.arpy.com/uploads/profile_pictures/$userId.jpg';
  }
}
