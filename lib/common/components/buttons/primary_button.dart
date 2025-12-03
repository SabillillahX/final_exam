import 'package:flutter/material.dart';

import '../../theme/colors.dart';
import '../../theme/fonts.dart';
import '../../utils/helpers.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    this.onPressed,
    this.fontSize = 16,
    required this.height,
    required this.text,
  });

  final void Function()? onPressed;
  final double height;
  final double fontSize;
  final String text;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        fixedSize: Size.fromHeight(height),
        foregroundColor: whiteColor,
        shadowColor: primaryColor.withOpacity(0.4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(decideButtonRadius(height)),
        ),
      ),
      child: Text(text, style: fontReguler.copyWith(fontSize: fontSize)),
    );
  }
}
