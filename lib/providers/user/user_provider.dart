import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../data/models/models.dart';
import '../../../core/utils/utils.dart';
import '../../../repositories/repositories.dart';
import '../auth/auth.dart';
import 'user_state.dart';

part 'user_provider.g.dart';

@Riverpod(keepAlive: true)
class UserNotifier extends _$UserNotifier {
  late UserRepository _userRepo;

  @override
  UserState build() {
    _userRepo = ref.read(userRepositoryProvider);

    // Don't auto-load here to avoid circular dependency
    return const UserState();
  }

  Future<void> loadCurrentUser({bool forceRefresh = false}) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final user = await _userRepo.getCurrentUser(forceRefresh: forceRefresh);
      state = state.copyWith(user: user, isLoading: false);
      logger.i('✅ Current user loaded: ${user.id}');
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: error.toString(),
      );
      logger.e('❌ Failed to load current user: $error');
    }
  }

  Future<void> updateProfile(User user) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final updatedUser = await _userRepo.updateProfile(user);
      state = state.copyWith(user: updatedUser, isLoading: false);

      // Also update auth provider if this is the current user
      final authNotifier = ref.read(authNotifierProvider.notifier);
      authNotifier.updateUser(updatedUser);

      logger.i('✅ Profile updated successfully');
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: error.toString(),
      );
      logger.e('❌ Failed to update profile: $error');
    }
  }

  Future<void> updateProfilePicture(String imagePath) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _userRepo.updateProfilePicture(imagePath);

      // Reload user data to get updated profile picture
      await loadCurrentUser(forceRefresh: true);

      logger.i('✅ Profile picture updated successfully');
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: error.toString(),
      );
      logger.e('❌ Failed to update profile picture: $error');
    }
  }

  Future<void> updateCoverPhoto(String imagePath) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _userRepo.updateCoverPhoto(imagePath);

      // Reload user data to get updated cover photo
      await loadCurrentUser(forceRefresh: true);

      logger.i('✅ Cover photo updated successfully');
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: error.toString(),
      );
      logger.e('❌ Failed to update cover photo: $error');
    }
  }

  Future<void> updatePrivacySettings(PrivacySettings settings) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _userRepo.updatePrivacySettings(settings);

      // Update local state
      if (state.user != null) {
        final updatedUser = state.user!.copyWith(privacySettings: settings);
        state = state.copyWith(user: updatedUser, isLoading: false);
      }

      logger.i('✅ Privacy settings updated successfully');
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: error.toString(),
      );
      logger.e('❌ Failed to update privacy settings: $error');
    }
  }

  Future<void> updateNotificationSettings(NotificationSettings settings) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _userRepo.updateNotificationSettings(settings);

      // Update local state
      if (state.user != null) {
        final updatedUser =
            state.user!.copyWith(notificationSettings: settings);
        state = state.copyWith(user: updatedUser, isLoading: false);
      }

      logger.i('✅ Notification settings updated successfully');
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: error.toString(),
      );
      logger.e('❌ Failed to update notification settings: $error');
    }
  }

  Future<void> updateSecuritySettings(SecuritySettings settings) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _userRepo.updateSecuritySettings(settings);

      // Update local state
      if (state.user != null) {
        final updatedUser = state.user!.copyWith(securitySettings: settings);
        state = state.copyWith(user: updatedUser, isLoading: false);
      }

      logger.i('✅ Security settings updated successfully');
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: error.toString(),
      );
      logger.e('❌ Failed to update security settings: $error');
    }
  }

  Future<void> deleteAccount() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _userRepo.deleteAccount();
      state = const UserState();
      logger.i('✅ Account deleted successfully');
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        error: error.toString(),
      );
      logger.e('❌ Failed to delete account: $error');
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}
