import 'package:flutter/material.dart';

class MinimalFabButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? iconColor;
  final double size;

  const MinimalFabButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.backgroundColor,
    this.iconColor,
    this.size = 56.0,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor ?? Theme.of(context).colorScheme.primary,
      shape: const CircleBorder(),
      elevation: 6,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: SizedBox(
          height: size,
          width: size,
          child: Icon(
            icon,
            color: iconColor ?? Colors.white,
            size: 26,
          ),
        ),
      ),
    );
  }
}
