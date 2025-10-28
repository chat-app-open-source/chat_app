// custom_dropdown_field.dart
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../core/theme/theme.dart';

class CustomDropdownField<T> extends HookWidget {
  final String labelText;
  final String hintText;
  final IconData? prefixIcon;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final String? Function(T?)? validator;
  final bool enabled;

  const CustomDropdownField({
    super.key,
    required this.labelText,
    required this.hintText,
    this.prefixIcon,
    this.value,
    required this.items,
    this.onChanged,
    this.validator,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppTheme.getColors(context);
    final scale = AppTheme.getScaleFactor(context);
    final isFocused = useState(false);
    final hasError = useState(false);

    return Focus(
      onFocusChange: (focused) {
        isFocused.value = focused;
        if (focused) hasError.value = false;
      },
      child: DropdownButtonFormField<T>(
        value: value,
        hint: Text(hintText,
            style: TextStyle(color: colors.textHint, fontSize: 14 * scale)),
        decoration: InputDecoration(
          labelText: labelText,
          prefixIcon: prefixIcon != null
              ? Icon(
                  prefixIcon,
                  color: hasError.value
                      ? colors.error
                      : isFocused.value
                          ? colors.primary
                          : colors.textSecondary,
                  size: 20 * scale,
                )
              : null,
          filled: true,
          fillColor: enabled
              ? (isFocused.value
                  ? colors.card.withOpacity(0.6)
                  : colors.card.withOpacity(0.2))
              : colors.card.withOpacity(0.2),
          border: _border(colors, hasError.value, false),
          enabledBorder: _border(colors, hasError.value, false),
          focusedBorder: _border(colors, hasError.value, true),
          errorBorder: _border(colors, true, false),
          focusedErrorBorder: _border(colors, true, true),
          contentPadding: EdgeInsets.symmetric(
              horizontal: 16 * scale, vertical: 14 * scale),
          labelStyle: TextStyle(
            color: hasError.value
                ? colors.error
                : isFocused.value
                    ? colors.primary
                    : colors.textSecondary,
            fontSize: 14 * scale,
            fontWeight: FontWeight.w500,
          ),
          errorStyle: TextStyle(color: colors.error, fontSize: 12 * scale),
        ),
        items: items,
        onChanged: enabled ? onChanged : null,
        validator: (v) {
          final err = validator?.call(v);
          hasError.value = err != null;
          return err;
        },
        dropdownColor: colors.surface,
        icon: Icon(Icons.keyboard_arrow_down_rounded,
            color: colors.textSecondary),
        style: TextStyle(color: colors.textPrimary, fontSize: 14 * scale),
      ),
    );
  }

  OutlineInputBorder _border(AppThemeColors colors, bool error, bool focused) {
    final color = error
        ? colors.error
        : focused
            ? colors.primary
            : colors.textSecondary.withOpacity(0.2);
    final width = focused || error ? 2.0 : 1.5;
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
