import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/theme/theme.dart';

class CustomPasswordFormField extends HookConsumerWidget {
  final String? initialValue;
  final String? hintText;
  final String? labelText;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final TextEditingController? controller;
  final bool enabled;
  final bool autofocus;

  const CustomPasswordFormField({
    super.key,
    this.initialValue,
    this.hintText,
    this.labelText,
    this.validator,
    this.onChanged,
    this.controller,
    this.enabled = true,
    this.autofocus = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final obscureText = useState(true);
    final colors = AppTheme.getColors(context);
    final scale = AppTheme.getScaleFactor(context);

    return TextFormField(
      controller: controller,
      initialValue: controller != null ? null : initialValue,
      keyboardType: TextInputType.visiblePassword,
      obscureText: obscureText.value,
      enabled: enabled,
      autofocus: autofocus,
      validator: validator,
      onChanged: onChanged,
      style: TextStyle(
        color: enabled ? colors.textPrimary : colors.textHint,
        fontSize: 14 * scale,
        fontWeight: FontWeight.w500,
        height: 1.4,
      ),
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        prefixIcon: Icon(Icons.lock_outline,
            color: colors.textSecondary, size: 20 * scale),
        suffixIcon: IconButton(
          icon: Icon(
            obscureText.value
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: colors.textSecondary,
            size: 20 * scale,
          ),
          onPressed: () => obscureText.value = !obscureText.value,
        ),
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
      cursorColor: colors.primary,
      cursorWidth: 2.0,
      cursorHeight: 18 * scale,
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
