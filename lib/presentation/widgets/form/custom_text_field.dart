import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/theme/theme.dart';

class CustomTextFormField extends ConsumerWidget {
  final String? initialValue;
  final String? hintText;
  final String? labelText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final TextEditingController? controller;
  final bool readOnly;
  final VoidCallback? onTap;
  final bool enabled;
  final bool autofocus;
  final int? maxLength;
  final int? maxLines;
  final bool showClearIcon;
  final VoidCallback? onSuffixTap;

  const CustomTextFormField({
    super.key,
    this.initialValue,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.validator,
    this.onChanged,
    this.controller,
    this.readOnly = false,
    this.onTap,
    this.enabled = true,
    this.autofocus = false,
    this.maxLength,
    this.maxLines = 1,
    this.showClearIcon = false,
    this.onSuffixTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = AppTheme.getColors(context);
    final scale = AppTheme.getScaleFactor(context);
    final ctrl = controller ?? TextEditingController(text: initialValue);

    return TextFormField(
      controller: ctrl,
      initialValue: controller != null ? null : initialValue,
      keyboardType: keyboardType ?? TextInputType.text,
      readOnly: readOnly,
      enabled: enabled,
      autofocus: autofocus,
      maxLength: maxLength,
      maxLines: maxLines,
      onChanged: onChanged,
      onTap: onTap,
      validator: validator,
      style: TextStyle(
        color: enabled ? colors.textPrimary : colors.textHint,
        fontSize: 14 * scale,
        fontWeight: FontWeight.w500,
        height: 1.4,
      ),
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: colors.textSecondary, size: 20 * scale)
            : null,
        suffixIcon: _buildSuffixIcon(colors, scale, ctrl),
        filled: true,
        fillColor: enabled
            ? colors.card.withOpacity(0.2)
            : colors.card.withOpacity(0.1),
        border: _border(colors, false, false),
        enabledBorder: _border(colors, false, false),
        focusedBorder: _border(colors, false, true),
        errorBorder: _border(colors, true, false),
        focusedErrorBorder: _border(colors, true, true),
        disabledBorder: _border(colors, false, false),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16 * scale,
          vertical: 14 * scale,
        ),
        labelStyle: TextStyle(
          color: colors.textSecondary,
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
        floatingLabelBehavior: FloatingLabelBehavior.auto,
      ),
      cursorColor: colors.primary,
      cursorWidth: 2.0,
      cursorHeight: 18 * scale,
      cursorRadius: const Radius.circular(1),
    );
  }

  Widget? _buildSuffixIcon(
      AppThemeColors colors, double scale, TextEditingController ctrl) {
    if (suffixIcon != null) {
      return IconButton(
        icon: Icon(suffixIcon, color: colors.textSecondary, size: 20 * scale),
        onPressed: onSuffixTap,
      );
    }

    if (showClearIcon && ctrl.text.isNotEmpty) {
      return IconButton(
        icon: Icon(Icons.clear, color: colors.textSecondary, size: 18 * scale),
        onPressed: () {
          ctrl.clear();
          onChanged?.call('');
        },
      );
    }

    return null;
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
