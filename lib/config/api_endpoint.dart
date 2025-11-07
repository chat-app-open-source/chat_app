import 'app_config.dart';

class ApiEndpoints {
  // Base URL with API version
  static const String baseUrl = '${AppConfig.apiBaseUrl}/api/v1';

  // Authentication Endpoints
  static const String register = '$baseUrl/auth/register';
  static const String verifyEmail = '$baseUrl/auth/verify-email';
  static const String login = '$baseUrl/auth/login';
  static const String verify2FALogin = '$baseUrl/auth/verify-2fa-login';
  static const String resendOTP = '$baseUrl/auth/resend-otp';
  static const String refreshToken = '$baseUrl/auth/refresh-token';
  static const String forgotPassword = '$baseUrl/auth/forgot-password';
  static const String verifyPasswordResetOTP =
      '$baseUrl/auth/verify-password-reset-otp';
  static const String resetPassword = '$baseUrl/auth/reset-password';
  static const String changePassword =
      '$baseUrl/auth/change-password'; // Requires authentication
  static const String logout =
      '$baseUrl/auth/logout'; // Requires authentication
  static const String logoutAll =
      '$baseUrl/auth/logout-all'; // Requires authentication
  static const String subscribeTopic =
      '$baseUrl/auth/subscribe-topic'; // Requires authentication
  static const String unsubscribeTopic =
      '$baseUrl/auth/unsubscribe-topic'; // Requires authentication
  static const String googleOAuth = '$baseUrl/auth/google';
  static const String googleCallback = '$baseUrl/auth/google/callback';
  static const String facebookOAuth = '$baseUrl/auth/facebook';
  static const String facebookCallback = '$baseUrl/auth/facebook/callback';
  static const String platformInfo =
      '$baseUrl/auth/platform-info'; // For testing

  // User Profile Endpoints
  static const String userProfile = '$baseUrl/users/profile';
  static const String searchUsers = '$baseUrl/users/search';
  static String getUserById(String userId) => '$baseUrl/users/$userId';
  static const String updateProfile = '$baseUrl/users/profile';

  // Settings Endpoints
  static const String updatePrivacy = '$baseUrl/users/privacy';
  static const String updateNotifications = '$baseUrl/users/notifications';
  static const String updateSecurity = '$baseUrl/users/security';
  static const String updateStatus = '$baseUrl/users/status';

  // Media Endpoints
  static const String updateProfilePicture = '$baseUrl/users/profile-picture';
  static const String updateCoverPhoto = '$baseUrl/users/cover-photo';

  // Account Management Endpoints
  static const String rotateKeys = '$baseUrl/users/rotate-keys';
  static const String deleteAccount = '$baseUrl/users/account';

  // Biometric Authentication Endpoints
  static const String biometricAuthenticationOptions =
      '$baseUrl/biometric/authentication/options';
  static const String biometricLogin = '$baseUrl/biometric/login';
  static const String biometricStatus =
      '$baseUrl/biometric/status'; // Requires authentication
  static const String biometricCredentials =
      '$baseUrl/biometric/credentials'; // Requires authentication
  static const String biometricRegistrationOptions =
      '$baseUrl/biometric/registration/options'; // Requires authentication
  static const String biometricRegistrationVerify =
      '$baseUrl/biometric/registration/verify'; // Requires authentication
  static const String biometricRemoveCredential =
      '$baseUrl/biometric/credentials/remove'; // Requires authentication

  // Two-Factor Authentication Endpoints
  static const String twoFAStatus =
      '$baseUrl/2fa/status'; // Requires authentication
  static const String enable2FA =
      '$baseUrl/2fa/enable'; // Requires authentication
  static const String verify2FA =
      '$baseUrl/2fa/verify'; // Requires authentication
  static const String disable2FA =
      '$baseUrl/2fa/disable'; // Requires authentication
  static const String generateBackupCodes =
      '$baseUrl/2fa/backup-codes/generate'; // Requires authentication

  // Session Management Endpoints
  static const String sessions = '$baseUrl/sessions'; // Requires authentication
  static const String terminateSession =
      '$baseUrl/sessions'; // Requires authentication (with :sessionId)
  static const String terminateOtherSessions =
      '$baseUrl/sessions/terminate-others'; // Requires authentication

  // Chat and Media Endpoints
  static const String uploadFile =
      '$baseUrl/files/upload'; // Moved to /files for consistency
  static const String chat = '$baseUrl/chat'; // Placeholder for chat routes
  static const String calls = '$baseUrl/calls'; // Placeholder for call routes
  static const String meetings =
      '$baseUrl/meetings'; // Placeholder for meeting routes
  static const String stories =
      '$baseUrl/stories'; // Placeholder for story routes
  static const String files =
      '$baseUrl/files'; // Placeholder for file routes (beyond upload)

  // Utility method to build endpoint with parameters
  static String buildEndpoint(String base, {Map<String, dynamic>? params}) {
    if (params == null || params.isEmpty) return base;

    final queryString = params.entries
        .map((e) => '${e.key}=${Uri.encodeComponent(e.value.toString())}')
        .join('&');
    return '$base?$queryString';
  }
}
