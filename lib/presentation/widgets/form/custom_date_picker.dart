import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/theme/theme.dart';

class CustomDateFormField extends ConsumerWidget {
  final String labelText;
  final String hintText;
  final DateTime? selectedDate;
  final ValueChanged<DateTime?> onDateSelected;
  final String? Function(String?)? validator;
  final bool enabled;

  const CustomDateFormField({
    super.key,
    required this.labelText,
    required this.hintText,
    this.selectedDate,
    required this.onDateSelected,
    this.validator,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = AppTheme.getColors(context);
    final scale = AppTheme.getScaleFactor(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final displayText = selectedDate != null
        ? '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
        : '';

    Future<void> pickDate() async {
      if (!enabled) return;
      final picked = await showDatePicker(
        context: context,
        initialDate: selectedDate ??
            DateTime.now().subtract(const Duration(days: 365 * 18)),
        firstDate: DateTime(1900),
        lastDate: DateTime.now(),
        builder: (context, child) => Theme(
          data: theme.copyWith(
            colorScheme: isDark
                ? ColorScheme.dark(
                    primary: colors.primary,
                    onPrimary: colors.surface,
                    surface: colors.surface,
                    onSurface: colors.textPrimary)
                : ColorScheme.light(
                    primary: colors.primary,
                    onPrimary: colors.surface,
                    surface: colors.surface,
                    onSurface: colors.textPrimary),
            dialogBackgroundColor: colors.surface,
          ),
          child: child!,
        ),
      );
      if (picked != null && context.mounted) onDateSelected(picked);
    }

    return TextFormField(
      readOnly: true,
      enabled: enabled,
      onTap: pickDate,
      validator: validator,
      controller: TextEditingController(text: displayText)
        ..selection = TextSelection.collapsed(offset: displayText.length),
      style: TextStyle(
          color: enabled ? colors.textPrimary : colors.textHint,
          fontSize: 14 * scale,
          fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        prefixIcon: Icon(Icons.calendar_today,
            color: colors.textSecondary, size: 20 * scale),
        suffixIcon: Icon(Icons.keyboard_arrow_down_rounded,
            color: colors.textSecondary, size: 20 * scale),
        filled: true,
        fillColor: enabled
            ? colors.card.withOpacity(0.2)
            : colors.card.withOpacity(0.1),
        border: _border(colors, false, false),
        enabledBorder: _border(colors, false, false),
        focusedBorder: _border(colors, false, true),
        errorBorder: _border(colors, true, false),
        focusedErrorBorder: _border(colors, true, true),
        contentPadding:
            EdgeInsets.symmetric(horizontal: 16 * scale, vertical: 14 * scale),
        labelStyle: TextStyle(
            color: colors.textSecondary,
            fontSize: 14 * scale,
            fontWeight: FontWeight.w500),
        hintStyle: TextStyle(color: colors.textHint, fontSize: 14 * scale),
        errorStyle: TextStyle(color: colors.error, fontSize: 12 * scale),
      ),
    );
  }

  OutlineInputBorder _border(AppThemeColors c, bool error, bool focused) {
    final color = error
        ? c.error
        : focused
            ? c.primary
            : c.textSecondary.withOpacity(0.2);
    final width = error ? (focused ? 2.0 : 1.5) : (focused ? 2.0 : 1.5);
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
