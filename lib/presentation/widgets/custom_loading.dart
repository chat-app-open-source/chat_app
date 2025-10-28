// custom_loading.dart
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../core/theme/app_theme.dart';

class CustomLoadingIndicator extends HookWidget {
  final Color? backgroundColor;
  final bool withScaffold;
  final double size;
  final Color? color;

  const CustomLoadingIndicator({
    super.key,
    this.backgroundColor,
    this.withScaffold = false, // Changed default to false
    this.size = 1.0,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scale = AppTheme.getScaleFactor(context) * size;

    final loadingContent = Center(
      child: _SimpleCircleLoading(scale: scale, color: color),
    );

    // If withScaffold is true, wrap with Scaffold
    if (withScaffold) {
      return Scaffold(
        backgroundColor: backgroundColor ?? theme.scaffoldBackgroundColor,
        body: loadingContent,
      );
    } else {
      // If without scaffold, just return the loading content
      return Container(
        color: backgroundColor ?? Colors.transparent,
        child: loadingContent,
      );
    }
  }
}

class _SimpleCircleLoading extends HookWidget {
  final double scale;
  final Color? color;

  const _SimpleCircleLoading({required this.scale, this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    final rotationAnimation = useAnimation(
      CurvedAnimation(parent: animationController, curve: Curves.linear),
    );

    final scaleAnimation = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.2), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 1.2, end: 1.0), weight: 1),
    ]).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    );

    return Transform.rotate(
      angle: rotationAnimation * 2 * 3.14159,
      child: ScaleTransition(
        scale: scaleAnimation,
        child: Container(
          width: 60 * scale,
          height: 60 * scale,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: (color ?? theme.colorScheme.primary).withOpacity(0.3),
              width: 3 * scale,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(3 * scale),
            child: CircularProgressIndicator(
              strokeWidth: 3 * scale,
              valueColor: AlwaysStoppedAnimation<Color>(
                color ?? theme.colorScheme.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Simple dots loading
class DotsLoading extends HookWidget {
  final double size;
  final Color? color;

  const DotsLoading({super.key, this.size = 1.0, this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scale = AppTheme.getScaleFactor(context) * size;
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 1400),
    )..repeat();

    final dot1Animation = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 1),
    ]).animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.0, 0.33, curve: Curves.easeInOut),
      ),
    );

    final dot2Animation = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 1),
    ]).animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.33, 0.66, curve: Curves.easeInOut),
      ),
    );

    final dot3Animation = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 1),
    ]).animate(
      CurvedAnimation(
        parent: animationController,
        curve: const Interval(0.66, 1.0, curve: Curves.easeInOut),
      ),
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _LoadingDot(
          animation: dot1Animation,
          color: color ?? theme.colorScheme.primary,
          size: 8 * scale,
        ),
        SizedBox(width: 6 * scale),
        _LoadingDot(
          animation: dot2Animation,
          color: color ?? theme.colorScheme.primary,
          size: 8 * scale,
        ),
        SizedBox(width: 6 * scale),
        _LoadingDot(
          animation: dot3Animation,
          color: color ?? theme.colorScheme.primary,
          size: 8 * scale,
        ),
      ],
    );
  }
}

class _LoadingDot extends StatelessWidget {
  final Animation<double> animation;
  final Color color;
  final double size;

  const _LoadingDot({
    required this.animation,
    required this.color,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.3 + (animation.value * 0.7)),
          ),
        );
      },
    );
  }
}

// Quick loading indicator for small areas
class SmallLoadingIndicator extends HookWidget {
  final double size;
  final Color? color;

  const SmallLoadingIndicator({super.key, this.size = 20, this.color});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 1000),
    )..repeat();

    final rotationAnimation = useAnimation(
      CurvedAnimation(parent: animationController, curve: Curves.linear),
    );

    return Transform.rotate(
      angle: rotationAnimation * 2 * 3.14159,
      child: SizedBox(
        width: size,
        height: size,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            color ?? theme.colorScheme.primary,
          ),
        ),
      ),
    );
  }
}
