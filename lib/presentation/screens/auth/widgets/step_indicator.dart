import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../../../core/theme/theme.dart';

class StepIndicator extends HookWidget {
  final int currentStep;
  final int totalSteps;
  final List<String> stepTitles;

  const StepIndicator({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    required this.stepTitles,
  });

  // Convert English numbers to Myanmar numbers
  String _convertToMyanmarNumber(int number) {
    const myanmarNumbers = ['၀', '၁', '၂', '၃', '၄', '၅', '၆', '၇', '၈', '၉'];
    return number.toString().split('').map((digit) {
      return myanmarNumbers[int.parse(digit)];
    }).join();
  }

  // Get step text in appropriate language
  String _getStepText(int current, int total, bool isMyanmar) {
    if (isMyanmar) {
      final currentMyanmar = _convertToMyanmarNumber(current);
      final totalMyanmar = _convertToMyanmarNumber(total);
      return 'အဆင့် $currentMyanmar / $totalMyanmar';
    } else {
      return 'Step $current of $total';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppTheme.getColors(context);
    final scale = AppTheme.getScaleFactor(context);
    final theme = Theme.of(context);

    // Get current locale to determine language
    final locale = Localizations.localeOf(context);
    final isMyanmar = locale.languageCode == 'my';

    return Column(
      children: [
        Text(
          _getStepText(currentStep + 1, totalSteps, isMyanmar),
          style: theme.textTheme.labelSmall?.copyWith(
            color: colors.textSecondary,
            fontWeight: FontWeight.w500,
            fontSize: 10 * scale,
          ),
        ),
        SizedBox(height: 6 * scale),
        SizedBox(
          height: 24 * scale,
          child: Stack(
            children: [
              // Background progress line
              Positioned(
                top: 10 * scale,
                left: 16 * scale,
                right: 16 * scale,
                child: Container(
                  height: 2 * scale,
                  decoration: BoxDecoration(
                    color: colors.card,
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              ),
              // Progress line fill
              Positioned(
                top: 10 * scale,
                left: 16 * scale,
                right: 16 * scale,
                child: AnimatedFractionallySizedBox(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  alignment: Alignment.centerLeft,
                  widthFactor: (currentStep + 1) / totalSteps,
                  child: Container(
                    height: 2 * scale,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradientHorizontal,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ),
              ),
              // Step circles
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(totalSteps, (index) {
                  final isCompleted = index <= currentStep;
                  final isCurrent = index == currentStep;

                  return Container(
                    width: 20 * scale,
                    height: 20 * scale,
                    alignment: Alignment.center,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      width: 18 * scale,
                      height: 18 * scale,
                      decoration: BoxDecoration(
                        color: isCompleted ? colors.primary : colors.card,
                        gradient: isCompleted && !isCurrent
                            ? AppColors.primaryGradient
                            : null,
                        shape: BoxShape.circle,
                        border: isCurrent
                            ? Border.all(
                                color: colors.primary,
                                width: 2 * scale,
                              )
                            : Border.all(
                                color: colors.textSecondary.withOpacity(0.3),
                                width: 1 * scale,
                              ),
                        boxShadow: isCompleted
                            ? [
                                BoxShadow(
                                  color: colors.primary.withOpacity(0.2),
                                  blurRadius: 3,
                                  offset: const Offset(0, 1),
                                )
                              ]
                            : null,
                      ),
                      child: Center(
                        child: isCompleted
                            ? Icon(
                                isCurrent
                                    ? Icons.circle_rounded
                                    : Icons.check_rounded,
                                color: colors.surface,
                                size: isCurrent ? 8 * scale : 10 * scale,
                              )
                            : Text(
                                isMyanmar
                                    ? _convertToMyanmarNumber(index + 1)
                                    : '${index + 1}',
                                style: TextStyle(
                                  color: isCompleted
                                      ? colors.surface
                                      : colors.textSecondary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 8 * scale,
                                  height: 1.0,
                                ),
                              ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
        SizedBox(height: 8 * scale),
      ],
    );
  }
}
