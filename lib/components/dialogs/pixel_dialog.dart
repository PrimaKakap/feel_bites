//lib/components/dialogs/pixel_dialog.dart
import 'package:flutter/material.dart';
import 'package:feeling_bite/components/buttons/primary_pixel_button.dart';
import 'package:feeling_bite/constants/colors.dart';
import 'package:feeling_bite/constants/font.dart';

class PixelDialog extends StatelessWidget {
  final String title;
  final String message;
  final String buttonText;
  final VoidCallback onConfirm;

  const PixelDialog({
    super.key,
    required this.title,
    required this.message,
    this.buttonText = 'Oke',
    required this.onConfirm,
  });

  static Future<void> show(
    BuildContext context, {
    required String title,
    required String message,
    String buttonText = 'Oke',
    VoidCallback? onConfirm,
  }) {
    return showDialog(
      context: context,
      builder: (ctx) => PixelDialog(
        title: title,
        message: message,
        buttonText: buttonText,
        onConfirm: () {
          Navigator.of(ctx).pop();
          onConfirm?.call();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.cardPurple,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.titleOutlinePink, width: 3),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: AppFonts.subtitleStyle(fontSize: 18)),
            const SizedBox(height: 14),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppFonts.bodyStyle(fontSize: 15),
            ),
            const SizedBox(height: 22),
            PrimaryPixelButton(
              label: buttonText,
              width: 160,
              height: 42,
              onPressed: onConfirm,
            ),
          ],
        ),
      ),
    );
  }
}