import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// "Don't have an account? Register" style footer.
class AuthSwitchPrompt extends StatelessWidget {
  const AuthSwitchPrompt({
    super.key,
    required this.question,
    required this.actionLabel,
    required this.onPressed,
  });

  final String question;
  final String actionLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(question, style: const TextStyle(color: AppColors.textSecondary)),
        TextButton(onPressed: onPressed, child: Text(actionLabel)),
      ],
    );
  }
}
