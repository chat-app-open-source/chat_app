import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/utils/utils.dart';
import '../../../providers/providers.dart';
import '../home/home_screen.dart';
import '../loading/loading_screen.dart';
import 'sign_in_screen.dart';

class AuthWrapper extends HookConsumerWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifierProvider);
    final authNotifier = ref.read(authNotifierProvider.notifier);

    useEffect(() {
      var mounted = true;

      Future.microtask(() async {
        if (mounted) {
          try {
            await authNotifier.checkAuthStatus();
          } catch (error) {
            if (mounted) {
              logger.e('Auth initialization error: $error');
            }
          }
        }
      });

      return () {
        mounted = false;
      };
    }, const []);
    if (authState.isInitializing) {
      return const LoadingScreen();
    }

    if (authState.isLoading) {
      return const LoadingScreen();
    }
    return authState.isAuthenticated
        ? const HomeScreen()
        : const SignInScreen();
  }
}
