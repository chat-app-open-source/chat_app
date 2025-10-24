import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../core/theme/theme.dart';

class CustomSliverAppBar extends HookWidget {
  final String title;
  final Widget? leadingImage;
  final VoidCallback? onSettingsTap;
  final ScrollController scrollController;
  final ValueNotifier<bool> isScrolledNotifier;
  final ValueNotifier<double> sigmaValueNotifier;
  final Gradient? backgroundGradient;
  final Color? appBarScrolledColor;
  final Color? titleColor;

  const CustomSliverAppBar({
    super.key,
    required this.title,
    this.leadingImage,
    this.onSettingsTap,
    required this.scrollController,
    required this.isScrolledNotifier,
    required this.sigmaValueNotifier,
    this.backgroundGradient = AppColors.primaryGradient,
    this.appBarScrolledColor,
    this.titleColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scale = AppTheme.getScaleFactor(context);

    useEffect(() {
      void listener() {
        final offset = scrollController.offset;
        isScrolledNotifier.value = offset > 50;
      }

      scrollController.addListener(listener);
      return () => scrollController.removeListener(listener);
    }, [scrollController]);

    return Stack(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: backgroundGradient,
          ),
          child: ValueListenableBuilder<double>(
            valueListenable: sigmaValueNotifier,
            builder: (context, sigma, child) {
              return BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: sigma * 3,
                  sigmaY: sigma * 3,
                ),
                child: Container(
                  color: Colors.transparent,
                ),
              );
            },
          ),
        ),

        // Custom App Bar
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: ValueListenableBuilder<bool>(
            valueListenable: isScrolledNotifier,
            builder: (context, scrolled, child) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: kToolbarHeight + MediaQuery.of(context).padding.top,
                padding:
                    EdgeInsets.only(top: MediaQuery.of(context).padding.top),
                decoration: BoxDecoration(
                  color: scrolled
                      ? (appBarScrolledColor ?? AppColors.primary)
                          .withOpacity(0.95)
                      : Colors.transparent,
                  borderRadius: scrolled
                      ? BorderRadius.zero
                      : const BorderRadius.only(
                          bottomLeft: Radius.circular(20),
                          bottomRight: Radius.circular(20),
                        ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Title on left side
                      AnimatedOpacity(
                        opacity: scrolled ? 1.0 : 1.0,
                        duration: const Duration(milliseconds: 200),
                        child: Row(
                          children: [
                            if (leadingImage != null)
                              Padding(
                                padding: const EdgeInsets.only(right: 12.0),
                                child: leadingImage,
                              ),
                            Text(
                              title,
                              style: theme.textTheme.headlineMedium?.copyWith(
                                color: titleColor ?? AppColors.surfaceLight,
                                fontWeight: FontWeight.w700,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      // Settings icon
                      if (onSettingsTap != null)
                        IconButton(
                          onPressed: onSettingsTap,
                          icon: Icon(
                            Icons.settings,
                            color: AppColors.surfaceLight,
                            size: 24 * scale,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class CustomSliverBottomSheet extends StatelessWidget {
  final ScrollController scrollController;
  final ValueNotifier<double> bottomSheetHeightNotifier;
  final ValueNotifier<double> sigmaValueNotifier;
  final double screenHeight;
  final double initialChildSize;
  final double minChildSize;
  final double maxChildSize;
  final Widget child;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;

  const CustomSliverBottomSheet({
    super.key,
    required this.scrollController,
    required this.bottomSheetHeightNotifier,
    required this.sigmaValueNotifier,
    required this.screenHeight,
    required this.child,
    this.initialChildSize = 0.86,
    this.minChildSize = 0.86,
    this.maxChildSize = 0.86,
    this.backgroundColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return DraggableScrollableSheet(
      initialChildSize: initialChildSize,
      minChildSize: minChildSize,
      maxChildSize: maxChildSize,
      builder: (context, scrollController) {
        return LayoutBuilder(
          builder: (context, constraints) {
            // Use post-frame callback to avoid setState during build
            WidgetsBinding.instance.addPostFrameCallback((_) {
              final newHeight = constraints.maxHeight;
              if (bottomSheetHeightNotifier.value != newHeight) {
                bottomSheetHeightNotifier.value = newHeight;

                // Calculate blur effect after build is complete
                final temp = 1 - (newHeight / screenHeight);
                sigmaValueNotifier.value = temp > 0.28
                    ? 1
                    : temp <= 0.23
                        ? 0
                        : temp < 0.33
                            ? temp
                            : temp < 0.29
                                ? temp + 0.2
                                : temp + 0.1;
              }
            });

            return Container(
              decoration: BoxDecoration(
                color: backgroundColor ??
                    (isDark ? AppColors.surfaceDark : AppColors.surfaceLight),
                borderRadius: borderRadius ??
                    const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.textSecondaryLight.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 10,
                  ),
                ],
              ),
              child: SingleChildScrollView(
                controller: scrollController,
                physics: const ClampingScrollPhysics(),
                child: child,
              ),
            );
          },
        );
      },
    );
  }
}

// Header widget for the bottom sheet content with animated subtitle only
class CustomSliverHeader extends HookWidget {
  final String? subtitle;
  final Widget? leadingImage;
  final Color? subtitleColor;
  final EdgeInsets? padding;
  final ScrollController scrollController;
  final ValueNotifier<bool> isScrolledNotifier;

  const CustomSliverHeader({
    super.key,
    this.subtitle,
    this.leadingImage,
    this.subtitleColor,
    this.padding,
    required this.scrollController,
    required this.isScrolledNotifier,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scale = AppTheme.getScaleFactor(context);

    return ValueListenableBuilder<bool>(
      valueListenable: isScrolledNotifier,
      builder: (context, scrolled, child) {
        return Padding(
          padding: padding ?? EdgeInsets.all(24 * scale),
          child: Column(
            children: [
              if (leadingImage != null) ...[
                leadingImage!,
                SizedBox(height: 16 * scale),
              ],
              if (subtitle != null)
                AnimatedOpacity(
                  opacity: scrolled ? 0.0 : 1.0,
                  duration: const Duration(milliseconds: 200),
                  child: Text(
                    subtitle!,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              SizedBox(height: 4),
            ],
          ),
        );
      },
    );
  }
}
