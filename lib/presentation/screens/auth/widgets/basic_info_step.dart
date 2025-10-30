import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/theme/theme.dart';
import '../../../../core/utils/validations.dart';
import '../../../../i18n/strings.g.dart';
import '../../../widgets/widgets.dart';

class SignupBasicInfoStep extends HookConsumerWidget {
  final void Function(String, String) onInfoUpdated;
  final String? initialFirstName;
  final String? initialLastName;

  const SignupBasicInfoStep({
    super.key,
    required this.onInfoUpdated,
    this.initialFirstName,
    this.initialLastName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Translations.of(context);
    final scale = AppTheme.getScaleFactor(context);

    // FIXED: Use initial values to preserve data when going back
    final firstCtrl = useTextEditingController(text: initialFirstName ?? '');
    final lastCtrl = useTextEditingController(text: initialLastName ?? '');

    final update = useMemoized(
      () => () => WidgetsBinding.instance.addPostFrameCallback((_) {
            onInfoUpdated(firstCtrl.text.trim(), lastCtrl.text.trim());
          }),
      [firstCtrl.text, lastCtrl.text],
    );

    useEffect(() {
      firstCtrl.addListener(update);
      lastCtrl.addListener(update);
      return () {
        firstCtrl.removeListener(update);
        lastCtrl.removeListener(update);
      };
    }, [update]);

    return Column(
      children: [
        CustomTextFormField(
          labelText: t.signup.firstName,
          hintText: 'John',
          prefixIcon: Icons.person_outline,
          validator: (v) => Validations.validateName(v, t),
          controller: firstCtrl,
          autofocus: true,
        ),
        SizedBox(height: 20 * scale),
        CustomTextFormField(
          labelText: t.signup.lastName,
          hintText: 'Doe',
          prefixIcon: Icons.person_outline,
          validator: (v) => Validations.validateName(v, t),
          controller: lastCtrl,
        ),
      ],
    );
  }
}
