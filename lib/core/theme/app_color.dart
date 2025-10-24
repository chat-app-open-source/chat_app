import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF667EEA);
  static const Color primaryDark = Color(
    0xFF764BA2,
  );
  static const Color primaryLight = Color(0xFF8A6DEB);

  static const Color secondary = Color(
    0xFF00E5FF,
  );
  static const Color secondaryDark = Color(
    0xFF00B8D4,
  );

  static const Color backgroundLight = Color(
    0xFFF8FBFF,
  );
  static const Color backgroundDark = Color(
    0xFF121826,
  );

  static const Color surfaceLight = Colors.white;
  static const Color surfaceDark = Color(
    0xFF1A2235,
  );
  static const Color cardLight = Color(0xFFF0F4FF);
  static const Color cardDark = Color(0xFF1E2A3D);

  static const Color textPrimaryLight = Color(
    0xFF1A1D2E,
  );
  static const Color textPrimaryDark = Color(
    0xFFE8EAED,
  );
  static const Color textSecondaryLight = Color(
    0xFF5A6376,
  );
  static const Color textSecondaryDark = Color(
    0xFF9AA0A6,
  );
  static const Color textHintLight = Color(
    0xFF8F95A3,
  );
  static const Color textHintDark = Color(0xFF6D737B);

  static const Color error = Color(0xFFFF5252);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFB74D);
  static const Color info = Color(0xFF29B6F6);

  static const Color sentMessageLight = Color(
    0xFF667EEA,
  );
  static const Color sentMessageDark = Color(
    0xFF764BA2,
  );
  static const Color receivedMessageLight = Color(
    0xFFE8EAF6,
  );
  static const Color receivedMessageDark = Color(
    0xFF2A3142,
  );
  static const Color typingIndicator = Color(
    0xFF667EEA,
  );
  static const Color onlineStatus = Color(0xFF4CAF50);
  static const Color offlineStatus = Color(0xFF9AA0A6);
  static const Color textHint = Color(0xFF8F95A3);

  static const Gradient primaryGradient = LinearGradient(
    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 1.0],
    transform: GradientRotation(
      -0.7854,
    ),
  );

  static const Gradient primaryGradient135 = LinearGradient(
    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient primaryGradientVertical = LinearGradient(
    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const Gradient primaryGradientHorizontal = LinearGradient(
    colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const Gradient secondaryGradient = LinearGradient(
    colors: [Color(0xFF00E5FF), Color(0xFF00B8D4)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient primaryGradientReversed = LinearGradient(
    colors: [Color(0xFF764BA2), Color(0xFF667EEA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient primaryGradientSoft = LinearGradient(
    colors: [Color(0xFF667EEA), Color(0xFF8A6DEB), Color(0xFF764BA2)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
