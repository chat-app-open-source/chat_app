import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/theme/theme.dart';
import '../../../../i18n/strings.g.dart';
import '../../../widgets/widgets.dart';

class SignupPersonalInfoStep extends HookConsumerWidget {
  final void Function({
    DateTime? dateOfBirth,
    String? gender,
  }) onInfoUpdated;
  final DateTime? initialDateOfBirth;
  final String? initialGender;

  const SignupPersonalInfoStep({
    super.key,
    required this.onInfoUpdated,
    this.initialDateOfBirth,
    this.initialGender,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = Translations.of(context);
    final scale = AppTheme.getScaleFactor(context);

    // FIXED: Use initial values to preserve data when going back
    final selectedDate = useState<DateTime?>(initialDateOfBirth);
    final selectedGender = useState<String?>(initialGender);

    // FIXED: Create stable dropdown items with unique values
    final genderItems = useMemoized(
        () => [
              DropdownMenuItem(
                value: 'male', // FIXED: Ensure unique value
                child: Text(t.common.male),
              ),
              DropdownMenuItem(
                value: 'female', // FIXED: Ensure unique value
                child: Text(t.common.female),
              ),
              DropdownMenuItem(
                value: 'other', // FIXED: Ensure unique value
                child: Text(t.common.other),
              ),
            ],
        [t.common.male, t.common.female, t.common.other]);

    final update = useMemoized(
      () => () => WidgetsBinding.instance.addPostFrameCallback((_) {
            onInfoUpdated(
              dateOfBirth: selectedDate.value,
              gender: selectedGender.value,
            );
          }),
      [selectedDate.value, selectedGender.value],
    );

    useEffect(() {
      update();
      return null;
    }, [selectedDate.value, selectedGender.value]);

    return Column(
      children: [
        CustomDateFormField(
          labelText: t.signup.dateOfBirth,
          hintText: 'DD/MM/YYYY',
          selectedDate: selectedDate.value,
          onDateSelected: (d) => selectedDate.value = d,
          validator: (_) =>
              selectedDate.value == null ? t.validation.required : null,
        ),
        SizedBox(height: 20 * scale),
        CustomDropdownFormField<String>(
          labelText: t.signup.gender,
          hintText: t.common.select,
          prefixIcon: Icons.person_outline,
          value: selectedGender.value,
          items: genderItems, // FIXED: Use stable items
          onChanged: (v) => selectedGender.value = v,
          validator: (v) => v == null ? t.validation.required : null,
        ),
      ],
    );
  }
}
