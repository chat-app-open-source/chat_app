import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/models/models.dart';

part 'user_state.freezed.dart';

@freezed
abstract class UserState with _$UserState {
  const factory UserState({
    User? user,
    @Default(false) bool isLoading,
    String? error,
  }) = _UserState;

  const UserState._();

  bool get hasUser => user != null;
  String get displayName => user?.firstName ?? 'User';
  String get fullName =>
      '${user?.firstName ?? ''} ${user?.lastName ?? ''}'.trim();
  String get username => user?.username ?? '';
  String get email => user?.email ?? '';
  String? get profilePicture => user?.profilePicture;
  String? get bio => user?.bio;
}
