// lib/presentation/widgets/forms/custom_dropdown_form_field.dart
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/theme/theme.dart';

class CustomDropdownFormField<T> extends ConsumerWidget {
  final String labelText;
  final String hintText;
  final IconData? prefixIcon;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final String? Function(T?)? validator;
  final bool enabled;

  const CustomDropdownFormField({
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
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = AppTheme.getColors(context);
    final scale = AppTheme.getScaleFactor(context);

    // FIXED: Ensure unique values in dropdown items with proper debugging
    final uniqueItems = _ensureUniqueItems(items);

    // FIXED: Validate that the current value exists in the items
    final validValue = _getValidValue(value, uniqueItems);

    return DropdownButtonFormField<T>(
      value: validValue,
      hint: Text(
        hintText,
        style: TextStyle(color: colors.textHint, fontSize: 14 * scale),
      ),
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: prefixIcon != null
            ? Icon(
                prefixIcon,
                color: colors.textSecondary,
                size: 20 * scale,
              )
            : null,
        filled: true,
        fillColor: enabled
            ? colors.card.withOpacity(0.2)
            : colors.card.withOpacity(0.1),
        border: _border(colors, false, false),
        enabledBorder: _border(colors, false, false),
        focusedBorder: _border(colors, false, true),
        errorBorder: _border(colors, true, false),
        focusedErrorBorder: _border(colors, true, true),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16 * scale,
          vertical: 14 * scale,
        ),
        labelStyle: TextStyle(
          color: colors.textSecondary,
          fontSize: 14 * scale,
          fontWeight: FontWeight.w500,
        ),
        errorStyle: TextStyle(color: colors.error, fontSize: 12 * scale),
      ),
      items: uniqueItems,
      onChanged: enabled ? onChanged : null,
      validator: validator,
      dropdownColor: colors.surface,
      icon: Icon(
        Icons.keyboard_arrow_down_rounded,
        color: colors.textSecondary,
      ),
      style: TextStyle(
        color: colors.textPrimary,
        fontSize: 14 * scale,
      ),
      // FIXED: Use a more stable key
      key: Key('dropdown_${labelText}_${uniqueItems.length}'),
    );
  }

  // FIXED: Better method to ensure unique dropdown items
  List<DropdownMenuItem<T>> _ensureUniqueItems(
      List<DropdownMenuItem<T>> items) {
    final seenValues = <T>{};
    final uniqueItems = <DropdownMenuItem<T>>[];

    for (final item in items) {
      if (item.value == null) {
        // Allow null items but only one
        if (!seenValues.contains(null as T)) {
          seenValues.add(null as T);
          uniqueItems.add(item);
        }
      } else if (!seenValues.contains(item.value!)) {
        seenValues.add(item.value as T);
        uniqueItems.add(item);
      }
    }

    return uniqueItems;
  }

  // FIXED: Validate and get correct value from items
  T? _getValidValue(T? currentValue, List<DropdownMenuItem<T>> items) {
    if (currentValue == null) return null;

    // Check if current value exists in the items
    final matchingItems = items.where((item) => item.value == currentValue);
    return matchingItems.length == 1 ? currentValue : null;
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
