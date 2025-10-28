// custom_date_field.dart
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../core/theme/theme.dart';

class CustomDateField extends HookWidget {
  final String labelText;
  final String hintText;
  final DateTime? selectedDate;
  final ValueChanged<DateTime?> onDateSelected;
  final String? Function(String?)? validator;
  final bool enabled;

  const CustomDateField({
    super.key,
    required this.labelText,
    required this.hintText,
    this.selectedDate,
    required this.onDateSelected,
    this.validator,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppTheme.getColors(context);
    final theme = Theme.of(context);
    final scale = AppTheme.getScaleFactor(context);
    final isDark = theme.brightness == Brightness.dark;
    final isFocused = useState(false);

    // Use a separate state for display text to avoid controller rebuild issues
    final displayText = useState<String>('');

    // Initialize and update display text without using controller during build
    useEffect(() {
      if (selectedDate != null) {
        final dateText =
            '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}';
        if (displayText.value != dateText) {
          displayText.value = dateText;
        }
      } else {
        displayText.value = '';
      }
      return null;
    }, [selectedDate]);

    // Create controller with initial value only once
    final textController = useTextEditingController.fromValue(
      TextEditingValue(text: displayText.value),
    );

    // Sync controller when displayText changes (after build)
    useEffect(() {
      if (textController.text != displayText.value) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          textController.text = displayText.value;
        });
      }
      return null;
    }, [displayText.value]);

    Future<void> selectDate(BuildContext context) async {
      if (!enabled) return;

      FocusScope.of(context).unfocus();

      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: selectedDate ??
            DateTime.now().subtract(const Duration(days: 365 * 18)),
        firstDate: DateTime(1900),
        lastDate: DateTime.now(),
        builder: (context, child) {
          return Theme(
            data: theme.copyWith(
              colorScheme: isDark
                  ? ColorScheme.dark(
                      primary: colors.primary,
                      onPrimary: colors.surface,
                      surface: colors.surface,
                      onSurface: colors.textPrimary,
                    )
                  : ColorScheme.light(
                      primary: colors.primary,
                      onPrimary: colors.surface,
                      surface: colors.surface,
                      onSurface: colors.textPrimary,
                    ),
              dialogBackgroundColor: colors.surface,
              textTheme: theme.textTheme.copyWith(
                bodyLarge:
                    TextStyle(color: colors.textPrimary, fontSize: 16 * scale),
                bodyMedium:
                    TextStyle(color: colors.textPrimary, fontSize: 14 * scale),
                labelLarge: TextStyle(
                    color: colors.textPrimary,
                    fontSize: 14 * scale,
                    fontWeight: FontWeight.w500),
              ),
            ),
            child: child!,
          );
        },
      );

      if (picked != null && context.mounted) {
        // Update display text which will trigger controller update after build
        final newDateText = '${picked.day}/${picked.month}/${picked.year}';
        displayText.value = newDateText;
        onDateSelected(picked);
      }
    }

    // Determine border color based on focus (error comes from Form)
    InputBorder getBorder(bool isError, bool isFocused) {
      final color = isError
          ? colors.error
          : isFocused
              ? colors.primary
              : colors.textSecondary.withOpacity(0.2);

      final width = isError ? (isFocused ? 2.0 : 1.5) : (isFocused ? 2.0 : 1.5);

      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return Focus(
      onFocusChange: (focused) => isFocused.value = focused,
      child: TextFormField(
        controller: textController,
        readOnly: true,
        enabled: enabled,
        onTap: () => selectDate(context),
        validator: validator,
        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,
          prefixIcon: Icon(
            Icons.calendar_today,
            color: isFocused.value ? colors.primary : colors.textSecondary,
            size: 20 * scale,
          ),
          suffixIcon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: colors.textSecondary,
            size: 20 * scale,
          ),
          filled: true,
          fillColor: enabled
              ? (isFocused.value
                  ? colors.card.withOpacity(0.6)
                  : colors.card.withOpacity(0.2))
              : colors.card.withOpacity(0.1),
          border: getBorder(false, false),
          enabledBorder: getBorder(false, false),
          focusedBorder: getBorder(false, true),
          errorBorder: getBorder(true, false),
          focusedErrorBorder: getBorder(true, true),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16 * scale,
            vertical: 14 * scale,
          ),
          labelStyle: TextStyle(
            color: isFocused.value ? colors.primary : colors.textSecondary,
            fontSize: 14 * scale,
            fontWeight: FontWeight.w500,
          ),
          hintStyle: TextStyle(
            color: colors.textHint,
            fontSize: 14 * scale,
          ),
          errorStyle: TextStyle(
            color: colors.error,
            fontSize: 12 * scale,
          ),
        ),
        style: TextStyle(
          color: enabled ? colors.textPrimary : colors.textHint,
          fontSize: 14 * scale,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
