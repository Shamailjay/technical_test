import 'package:flutter/material.dart';
import '../utils/validators.dart';

class PasswordRules extends StatelessWidget {
  final TextEditingController controller;

  const PasswordRules({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, _) {
        final password = value.text;

        final okLen = Validators.lengthOk(password);
        final okUpper = Validators.hasUpper(password);
        final okLower = Validators.hasLower(password);
        final okNum = Validators.hasNumber(password);
        final okSpec = Validators.hasSpecial(password);

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Password rules',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              _rule(okLen, '8–30 characters'),
              _rule(okUpper, 'At least 1 uppercase (A-Z)'),
              _rule(okLower, 'At least 1 lowercase (a-z)'),
              _rule(okNum, 'At least 1 number (0-9)'),
              _rule(okSpec, 'At least 1 special (!@#\$%^&*+)'),
            ],
          ),
        );
      },
    );
  }

  Widget _rule(bool ok, String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        children: [
          Icon(ok ? Icons.check_circle : Icons.cancel, size: 18),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
