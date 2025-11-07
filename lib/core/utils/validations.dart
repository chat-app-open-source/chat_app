import 'package:chat_app/i18n/strings.g.dart';

class Validations {
  static final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static final RegExp nameRegex = RegExp(r'^[a-zA-Z\s]+$');
  static final RegExp usernameRegex = RegExp(r'^[a-zA-Z0-9_]{3,20}$');
  static final RegExp phoneRegex = RegExp(r'^\+?[0-9]{8,15}$');

  static String? validateEmail(String? value, Translations t) {
    if (value == null || value.isEmpty) {
      return t.validation.required;
    }
    if (!emailRegex.hasMatch(value)) {
      return t.validation.invalidEmail;
    }
    return null;
  }

  static String? validateName(String? value, Translations t) {
    if (value == null || value.isEmpty) {
      return t.validation.required;
    }
    if (value.length < 2) {
      return t.validation.nameMinLength;
    }
    if (!nameRegex.hasMatch(value)) {
      return t.validation.nameInvalid;
    }
    return null;
  }

  static String? validateUsername(String? value, Translations t) {
    if (value == null || value.isEmpty) {
      return t.validation.required;
    }
    if (value.length < 3) {
      return t.validation.usernameMinLength;
    }
    if (value.length > 20) {
      return t.validation.usernameMaxLength;
    }
    if (!usernameRegex.hasMatch(value)) {
      return t.validation.usernameInvalid;
    }
    return null;
  }

  static String? validatePhoneNumber(String? value, Translations t) {
    if (value == null || value.isEmpty) {
      return null; // Phone number is optional
    }
    if (!phoneRegex.hasMatch(value)) {
      return t.validation.phoneInvalid;
    }
    return null;
  }

  static String? validatePassword(String? value, Translations t) {
    if (value == null || value.isEmpty) {
      return t.validation.required;
    }
    if (value.length < 8) {
      return t.validation.passwordMinLength;
    }
    if (!RegExp(r'(?=.*[A-Z])').hasMatch(value)) {
      return t.validation.passwordUppercase;
    }
    if (!RegExp(r'(?=.*[a-z])').hasMatch(value)) {
      return t.validation.passwordLowercase;
    }
    if (!RegExp(r'(?=.*\d)').hasMatch(value)) {
      return t.validation.passwordNumber;
    }
    if (!RegExp(r'(?=.*[@$!%*?&])').hasMatch(value)) {
      return t.validation.passwordSpecialChar;
    }
    return null;
  }

  static String? validateLoginPassword(String? value, Translations t) {
    if (value == null || value.isEmpty) {
      return t.validation.required;
    }
    return null;
  }

  static String? validateConfirmPassword(
    String? value,
    String? password,
    Translations t,
  ) {
    if (value == null || value.isEmpty) {
      return t.validation.required;
    }
    if (value != password) {
      return t.validation.passwordMismatch;
    }
    return null;
  }

  static String? validateDate(String? value, Translations t) {
    if (value == null || value.isEmpty) {
      return t.validation.required;
    }
    return null;
  }
}
