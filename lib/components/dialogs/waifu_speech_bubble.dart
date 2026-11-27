//lib/components/dialogs/waifu_speech_bubble.dart
import 'package:flutter/material.dart';
import 'package:feeling_bite/constants/colors.dart';
import 'package:feeling_bite/constants/font.dart';

class WaifuSpeechBubble extends StatelessWidget {
  final String text;

  const WaifuSpeechBubble({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.cardPurple,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.titleOutlinePink,
          width: 2.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppFonts.subtitleStyle(fontSize: 11),
      ),
    );
  }
}