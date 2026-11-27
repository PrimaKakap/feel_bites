//lib/components/cards/game_panel_card.dart
import 'package:flutter/material.dart';
import 'package:feeling_bite/constants/colors.dart';

class GamePanelCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color backgroundColor;

  const GamePanelCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
    this.backgroundColor = AppColors.cardPurple,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: child,
    );
  }
}