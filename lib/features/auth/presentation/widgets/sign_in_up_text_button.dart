import 'package:event_tap/core/utils/colors.dart';
import 'package:flutter/material.dart';

class SignInUpTextButton extends StatelessWidget {
  final void Function()? onPressed;
  final String firstText;
  final String secondText;
  const SignInUpTextButton({
    super.key,
    required this.firstText,
    required this.secondText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(firstText),
        TextButton(
          onPressed: onPressed,
          child: Text(secondText, style: TextStyle(color: AppColors.deepPink)),
        ),
      ],
    );
  }
}
