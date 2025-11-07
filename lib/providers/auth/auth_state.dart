import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/models/models.dart';

part 'auth_state.freezed.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    User? user,
    String? accessToken,
    String? refreshToken,
    String? sessionId,
    @Default(false) bool isLoading,
    @Default(true) bool isInitializing,
    @Default(false) bool isAuthenticated,
    String? error,
    @Default(false) bool hasInternet,
  }) = _AuthState;

  const AuthState._();

  bool get hasTokens => accessToken != null && refreshToken != null;
  bool get canRefresh => refreshToken != null && hasInternet;
  bool get hasSession => sessionId != null;
}
