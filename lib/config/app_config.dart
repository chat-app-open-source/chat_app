class AppConfig {
  static const String flavor = String.fromEnvironment(
    'FLAVOR',
    defaultValue: '',
  );

  static const String appName = String.fromEnvironment(
    'APP_NAME',
    defaultValue: '',
  );

  static const bool enableLogging = bool.fromEnvironment(
    'ENABLE_LOGGING',
    defaultValue: false,
  );

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: '',
  );

  // New configurations from backend
  static const String clientUrl = String.fromEnvironment(
    'CLIENT_URL',
    defaultValue: '',
  );

  static const String apiKey = String.fromEnvironment(
    'API_KEY',
    defaultValue: '',
  );

  static const String jwtExpire = String.fromEnvironment(
    'JWT_EXPIRE',
    defaultValue: '15m',
  );

  static const String jwtRefreshExpire = String.fromEnvironment(
    'JWT_REFRESH_EXPIRE',
    defaultValue: '7d',
  );

  static const String googleClientId = String.fromEnvironment(
    'GOOGLE_CLIENT_ID',
    defaultValue: '',
  );

  static const String facebookAppId = String.fromEnvironment(
    'FACEBOOK_APP_ID',
    defaultValue: '',
  );

  static const String firebaseProjectId = String.fromEnvironment(
    'FIREBASE_PROJECT_ID',
    defaultValue: '',
  );

  static const String firebaseClientEmail = String.fromEnvironment(
    'FIREBASE_CLIENT_EMAIL',
    defaultValue: '',
  );

  static const String storageBucket = String.fromEnvironment(
    'STORAGE_BUCKET',
    defaultValue: '',
  );

  static const int maxFileSize = int.fromEnvironment(
    'MAX_FILE_SIZE',
    defaultValue: 52428800,
  );

  static const String allowedFileTypes = String.fromEnvironment(
    'ALLOWED_FILE_TYPES',
    defaultValue:
        'image/jpeg,image/png,image/gif,video/mp4,audio/mpeg,application/pdf',
  );

  static const String uploadLimit = String.fromEnvironment(
    'UPLOAD_LIMIT',
    defaultValue: '50mb',
  );

  static const String turnServerUrl = String.fromEnvironment(
    'TURN_SERVER_URL',
    defaultValue: '',
  );

  static const String turnServerUsername = String.fromEnvironment(
    'TURN_SERVER_USERNAME',
    defaultValue: '',
  );

  static const String turnServerPassword = String.fromEnvironment(
    'TURN_SERVER_PASSWORD',
    defaultValue: '',
  );

  static const String fcmServerKey = String.fromEnvironment(
    'FCM_SERVER_KEY',
    defaultValue: '',
  );

  static const String rpId = String.fromEnvironment(
    'RP_ID',
    defaultValue: '',
  );

  static const String rpName = String.fromEnvironment(
    'RP_NAME',
    defaultValue: '',
  );

  static const String origin = String.fromEnvironment(
    'ORIGIN',
    defaultValue: '',
  );

  static const String expectedOrigins = String.fromEnvironment(
    'EXPECTED_ORIGINS',
    defaultValue: '',
  );

  static const String userVerification = String.fromEnvironment(
    'USER_VERIFICATION',
    defaultValue: '',
  );

  static const String attestationType = String.fromEnvironment(
    'ATTESTATION_TYPE',
    defaultValue: '',
  );

  static const int rateLimitLoginAttempts = int.fromEnvironment(
    'RATE_LIMIT_LOGIN_ATTEMPTS',
    defaultValue: 5,
  );

  static const int rateLimitLoginWindowMs = int.fromEnvironment(
    'RATE_LIMIT_LOGIN_WINDOW_MS',
    defaultValue: 900000,
  );

  static const int rateLimit2FAAttempts = int.fromEnvironment(
    'RATE_LIMIT_2FA_ATTEMPTS',
    defaultValue: 3,
  );

  static const int rateLimit2FAWindowMs = int.fromEnvironment(
    'RATE_LIMIT_2FA_WINDOW_MS',
    defaultValue: 300000,
  );

  static const int sessionTtlDays = int.fromEnvironment(
    'SESSION_TTL_DAYS',
    defaultValue: 7,
  );

  static const int inactiveSessionTimeoutMinutes = int.fromEnvironment(
    'INACTIVE_SESSION_TIMEOUT_MINUTES',
    defaultValue: 30,
  );

  static String get fullAppName =>
      '$appName${flavor != 'prod' ? '.$flavor' : ''}';
  static bool get isDev => flavor == 'dev';
  static bool get isProd => flavor == 'prod';
}
