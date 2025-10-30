import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/theme/theme.dart';
import '../../../../core/utils/validations.dart';
import '../../../../i18n/strings.g.dart';
import '../../../widgets/widgets.dart';

class SignupAccountInfoStep extends HookConsumerWidget {
  final void Function(String, String) onInfoUpdated;
  final String? initialEmail;
  final String? initialPassword;

  const SignupAccountInfoStep({
    super.key,
    required this.onInfoUpdated,
    this.initialEmail,
    this.initialPassword,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Translations.of(context);
    final scale = AppTheme.getScaleFactor(context);

    // FIXED: Use initial values to preserve data when going back
    final emailCtrl = useTextEditingController(text: initialEmail ?? '');
    final passCtrl = useTextEditingController(text: initialPassword ?? '');
    final confirmCtrl = useTextEditingController();

    final update = useMemoized(
      () => () => WidgetsBinding.instance.addPostFrameCallback((_) {
            if (passCtrl.text == confirmCtrl.text) {
              onInfoUpdated(emailCtrl.text.trim(), passCtrl.text);
            }
          }),
      [emailCtrl.text, passCtrl.text, confirmCtrl.text],
    );

    useEffect(() {
      emailCtrl.addListener(update);
      passCtrl.addListener(update);
      confirmCtrl.addListener(update);
      return () {
        emailCtrl.removeListener(update);
        passCtrl.removeListener(update);
        confirmCtrl.removeListener(update);
      };
    }, [update]);

    return Column(
      children: [
        CustomTextFormField(
          labelText: t.signup.email,
          hintText: 'your@email.com',
          prefixIcon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
          validator: (v) => Validations.validateEmail(v, t),
          controller: emailCtrl,
          autofocus: true,
        ),
        SizedBox(height: 20 * scale),
        CustomPasswordFormField(
          labelText: t.signup.password,
          validator: (v) => Validations.validatePassword(v, t),
          controller: passCtrl,
        ),
        SizedBox(height: 20 * scale),
        CustomPasswordFormField(
          labelText: t.signup.confirmPassword,
          validator: (v) =>
              Validations.validateConfirmPassword(v, passCtrl.text, t),
          controller: confirmCtrl,
        ),
      ],
    );
  }
}
