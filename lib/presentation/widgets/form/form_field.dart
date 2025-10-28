import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../../core/theme/theme.dart';
import '../../../i18n/strings.g.dart';

class CustomTextField extends HookWidget {
  final String? initialValue;
  final String? hintText;
  final String? labelText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final bool isPassword;
  final TextInputType? keyboardType;
  final String? Function(String?, Translations)? validator;
  final void Function(String)? onChanged;
  final TextEditingController? controller;
  final InputDecoration? decorationOverride;
  final TextStyle? textStyle;
  final int? maxLines;
  final bool readOnly;
  final VoidCallback? onTap;
  final bool enabled;
  final Color? fillColor;
  final FocusNode? focusNode;
  final bool showClearIcon;
  final VoidCallback? onSuffixTap;
  final bool autofocus; // Added autofocus parameter

  const CustomTextField({
    super.key,
    this.initialValue,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.isPassword = false,
    this.keyboardType,
    this.validator,
    this.onChanged,
    this.controller,
    this.decorationOverride,
    this.textStyle,
    this.maxLines = 1,
    this.readOnly = false,
    this.onTap,
    this.enabled = true,
    this.fillColor,
    this.focusNode,
    this.showClearIcon = false,
    this.onSuffixTap,
    this.autofocus = false, // Default to false
  });

  @override
  Widget build(BuildContext context) {
    final t = Translations.of(context);
    final ctrl = controller ?? useTextEditingController(text: initialValue);
    final obscure = useState<bool>(isPassword);
    final colors = AppTheme.getColors(context);
    final scale = AppTheme.getScaleFactor(context);
    final isFocused = useState<bool>(false);
    final validationError = useState<String?>(null);

    // Create a local focus node to avoid the parent-child issue
    final localFocusNode = useMemoized(() => focusNode ?? FocusNode());

    Widget? buildSuffixIcon() {
      final isEmpty = ctrl.text.isEmpty;

      if (isPassword) {
        return IconButton(
          icon: Icon(
            obscure.value
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: colors.textSecondary,
            size: 20 * scale,
          ),
          onPressed: () => obscure.value = !obscure.value,
        );
      } else if (showClearIcon && !isEmpty && isFocused.value) {
        return IconButton(
          icon: Icon(
            Icons.clear,
            color: colors.textSecondary,
            size: 18 * scale,
          ),
          onPressed: () {
            ctrl.clear();
            onChanged?.call('');
            // Clear validation error when clearing text
            WidgetsBinding.instance.addPostFrameCallback((_) {
              validationError.value = null;
            });
          },
        );
      } else if (suffixIcon != null) {
        return IconButton(
          icon: Icon(
            suffixIcon,
            color: colors.textSecondary,
            size: 20 * scale,
          ),
          onPressed: onSuffixTap,
        );
      }
      return null;
    }

    String? validateValue(String? value) {
      if (validator != null) {
        final error = validator!(value, t);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          validationError.value = error;
        });
        return error;
      }
      return null;
    }

    final hasError = validationError.value != null;

    final effectiveDecoration = decorationOverride ??
        InputDecoration(
          labelText: labelText,
          hintText: hintText,
          prefixIcon: prefixIcon != null
              ? Icon(
                  prefixIcon,
                  color: hasError
                      ? colors.error
                      : isFocused.value
                          ? colors.primary
                          : colors.textSecondary,
                  size: 20 * scale,
                )
              : null,
          suffixIcon: buildSuffixIcon(),
          filled: true,
          fillColor: fillColor ??
              (enabled
                  ? (isFocused.value
                      ? colors.card.withOpacity(0.6)
                      : colors.card.withOpacity(0.2))
                  : colors.card.withOpacity(0.2)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: colors.textSecondary.withOpacity(0.2),
              width: 1.5,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: hasError
                  ? colors.error
                  : colors.textSecondary.withOpacity(0.2),
              width: 1.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: hasError ? colors.error : colors.primary,
              width: 2.0,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: colors.error,
              width: 1.5,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: colors.error,
              width: 2.0,
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(
              color: colors.textHint.withOpacity(0.2),
              width: 1.0,
            ),
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16 * scale,
            vertical: 14 * scale,
          ),
          labelStyle: TextStyle(
            color: hasError
                ? colors.error
                : isFocused.value
                    ? colors.primary
                    : colors.textSecondary,
            fontSize: 14 * scale,
            fontWeight: FontWeight.w500,
          ),
          hintStyle: TextStyle(
            color: colors.textHint,
            fontSize: 14 * scale,
            fontWeight: FontWeight.w400,
          ),
          errorStyle: TextStyle(
            color: colors.error,
            fontSize: 12 * scale,
            fontWeight: FontWeight.w400,
          ),
          floatingLabelBehavior: FloatingLabelBehavior.auto,
          enabled: enabled,
          focusColor: colors.primary.withOpacity(0.1),
          hoverColor: colors.primary.withOpacity(0.05),
        );

    return Focus(
      onFocusChange: (focused) {
        isFocused.value = focused;
        // Clear validation error when focusing (optional)
        if (focused) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            validationError.value = null;
          });
        }
      },
      child: TextFormField(
        controller: ctrl,
        focusNode: localFocusNode, // Use local focus node
        autocorrect: !isPassword,
        enableSuggestions: !isPassword,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        obscureText: obscure.value,
        keyboardType: keyboardType ??
            (isPassword ? TextInputType.visiblePassword : TextInputType.text),
        validator: validateValue,
        onChanged: (value) {
          onChanged?.call(value);
        },
        decoration: effectiveDecoration,
        style: textStyle ??
            TextStyle(
              color: enabled ? colors.textPrimary : colors.textHint,
              fontSize: 14 * scale,
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
        maxLines: maxLines,
        readOnly: readOnly,
        onTap: onTap,
        cursorColor: colors.primary,
        cursorWidth: 2.0,
        cursorHeight: 18 * scale,
        cursorRadius: const Radius.circular(1),
        enabled: enabled,
        mouseCursor:
            enabled ? SystemMouseCursors.text : SystemMouseCursors.forbidden,
        autofocus: autofocus, // Added autofocus parameter
      ),
    );
  }
}
