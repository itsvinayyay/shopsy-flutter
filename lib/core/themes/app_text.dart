import 'package:flutter/material.dart';

class AppText extends StatelessWidget {
  final String text;
  final AppTextType? type;
  final TextStyle? style;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final FontWeight? fontWeight;
  final String? fontFamily;
  final double? fontSize;
  final FontStyle? fontStyle;
  final double? height;

  const AppText(
    this.text, {
    super.key,
    this.type,
    this.style,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.fontWeight,
    this.fontFamily, this.fontSize, this.fontStyle, this.height,
  });

  @override
  Widget build(BuildContext context) {
    final themedStyle = type?.resolve(context);
    final finalStyle = (style ?? themedStyle)?.copyWith(
      color: color,
      fontWeight: fontWeight,
      fontFamily: fontFamily,
      fontSize: fontSize,
      fontStyle: fontStyle,
      height: height
    );

    return Text(
      text,
      style: finalStyle,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

extension AppTextTypeExtension on AppTextType {
  TextStyle resolve(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return switch (this) {
      AppTextType.headlineLarge => textTheme.headlineLarge!,
      AppTextType.headlineMedium => textTheme.headlineMedium!,
      AppTextType.headlineSmall => textTheme.headlineSmall!,
      AppTextType.bodyLarge => textTheme.bodyLarge!,
      AppTextType.bodyMedium => textTheme.bodyMedium!,
      AppTextType.bodySmall => textTheme.bodySmall!,
      AppTextType.labelLarge => textTheme.labelLarge!,
    };
  }
}

enum AppTextType {
  headlineLarge,
  headlineMedium,
  headlineSmall,
  bodyLarge,
  bodyMedium,
  bodySmall,
  labelLarge,
}
