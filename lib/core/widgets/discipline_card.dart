import 'package:flutter/material.dart';
import 'package:trading_discipline/core/theme/app_theme.dart';

class DisciplineCard extends StatelessWidget {
  const DisciplineCard({
    super.key,
    this.padding = const EdgeInsets.all(20),
    this.child,
  });

  final EdgeInsetsGeometry padding;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.stroke),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}
