//lib/components/buttons/primary_pixel_button.dart
import 'package:flutter/material.dart';
import 'package:feeling_bite/constants/colors.dart';
import 'package:feeling_bite/constants/font.dart';

class PrimaryPixelButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final double width;
  final double height;
  final Color backgroundColor;

  const PrimaryPixelButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.width = 230,
    this.height = 48,
    this.backgroundColor = AppColors.buttonOrange,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: AppColors.textWhite,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          label,
          style: AppFonts.buttonStyle(),
        ),
      ),
    );
  }
}