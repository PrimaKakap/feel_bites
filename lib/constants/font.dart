//lib/constants/font.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:feeling_bite/constants/colors.dart';

class AppFonts {
  AppFonts._();

  static TextStyle titleStyle({double fontSize = 36}) {
    return GoogleFonts.silkscreen(
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      color: AppColors.textWhite,
      letterSpacing: 1.2,
    );
  }

  static TextStyle subtitleStyle({double fontSize = 15}) {
    return GoogleFonts.silkscreen(
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      color: AppColors.textWhite,
    );
  }

  static TextStyle buttonStyle({double fontSize = 18}) {
    return GoogleFonts.silkscreen(
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      color: AppColors.textWhite,
    );
  }

  static TextStyle bodyStyle({
    double fontSize = 14,
    Color color = AppColors.textWhite,
  }) {
    return GoogleFonts.pixelifySans(
      fontSize: fontSize,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }
}

/// Widget teks dengan garis tepi (stroke) ala judul pixel "Feeling Bite"
class PixelStrokeText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color fillColor;
  final Color strokeColor;
  final double strokeWidth;

  const PixelStrokeText({
    super.key,
    required this.text,
    this.fontSize = 34,
    this.fillColor = AppColors.textWhite,
    this.strokeColor = AppColors.titleOutlinePink,
    this.strokeWidth = 7,
  });

  @override
  Widget build(BuildContext context) {
    final baseStyle = AppFonts.titleStyle(fontSize: fontSize);

    return Stack(
      alignment: Alignment.center,
      children: [
        // Layer garis tepi pink
        Text(
          text,
          textAlign: TextAlign.center,
          style: baseStyle.copyWith(
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = strokeWidth
              ..strokeJoin = StrokeJoin.miter
              ..color = strokeColor,
          ),
        ),
        // Layer isi teks putih
        Text(
          text,
          textAlign: TextAlign.center,
          style: baseStyle.copyWith(color: fillColor),
        ),
      ],
    );
  }
}