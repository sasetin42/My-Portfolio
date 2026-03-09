import 'package:flutter/material.dart';

enum BodySize { large, medium, small }

class BodyTextUtil extends StatelessWidget {
  const BodyTextUtil({
    super.key,
    required this.text,
    this.size = BodySize.large,
    this.customFontSize,
    this.fontWeight,
    this.textColor,
    this.textAlignment,
    this.maxLines,
    this.softWrap,
    this.isOnInverseSurface,
    this.overflow,
  });

  final String text;
  final BodySize size;
  final double? customFontSize;
  final FontWeight? fontWeight;
  final Color? textColor;
  final TextAlign? textAlignment;
  final bool? isOnInverseSurface;

  final int? maxLines;
  final bool? softWrap;
  final TextOverflow? overflow;

  TextStyle? _getBaseStyle(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    switch (size) {
      case BodySize.large:
        return textTheme.bodyLarge;
      case BodySize.medium:
        return textTheme.bodyMedium;
      case BodySize.small:
        return textTheme.bodySmall;
    }
  }

  @override
  Widget build(BuildContext context) {
    final baseStyle = _getBaseStyle(context);

    final style = baseStyle?.copyWith(
      fontSize: customFontSize ?? baseStyle.fontSize,
      fontWeight: fontWeight ?? baseStyle.fontWeight,
      color:
          textColor ??
          (isOnInverseSurface ?? false
              ? Theme.of(context).colorScheme.onInverseSurface
              : Theme.of(context).colorScheme.onSurface),
    );

    return Text(
      text,
      textAlign: textAlignment,
      style: style,
      maxLines: maxLines,
      softWrap: softWrap,
      overflow: overflow,
    );
  }
}

enum HeadingSize { large, medium, small }

class HeadingTextUtil extends StatelessWidget {
  const HeadingTextUtil({
    super.key,
    required this.text,
    this.size = HeadingSize.large,
    this.customFontSize,
    this.fontWeight,
    this.textColor,
    this.textAlignment,
    this.isOnInverseSurface,
    this.maxLines,
    this.softWrap,
    this.overflow,
  });

  final String text;
  final HeadingSize size;
  final double? customFontSize;
  final FontWeight? fontWeight;
  final Color? textColor;
  final TextAlign? textAlignment;
  final bool? isOnInverseSurface;

  final int? maxLines;
  final bool? softWrap;
  final TextOverflow? overflow;

  TextStyle? _getBaseStyle(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    switch (size) {
      case HeadingSize.large:
        return textTheme.headlineLarge;
      case HeadingSize.medium:
        return textTheme.headlineMedium;
      case HeadingSize.small:
        return textTheme.headlineSmall;
    }
  }

  @override
  Widget build(BuildContext context) {
    final baseStyle = _getBaseStyle(context);

    final style = baseStyle?.copyWith(
      fontSize: customFontSize ?? baseStyle.fontSize,
      fontWeight: fontWeight ?? baseStyle.fontWeight,
      color:
          textColor ??
          (isOnInverseSurface ?? false
              ? Theme.of(context).colorScheme.onInverseSurface
              : Theme.of(context).colorScheme.onSurface),
    );

    return Text(
      text,
      textAlign: textAlignment,
      style: style,
      overflow: overflow,
      maxLines: maxLines,
      softWrap: softWrap,
    );
  }
}

enum DisplaySize { large, medium, small }

class DisplayTextUtil extends StatelessWidget {
  const DisplayTextUtil({
    super.key,
    required this.text,
    this.size = DisplaySize.large,
    this.customFontSize,
    this.fontWeight,
    this.textColor,
    this.textAlignment,
    this.isOnInverseSurface,
    this.maxLines,
    this.softWrap,
    this.overflow,
  });

  final String text;
  final DisplaySize size;
  final double? customFontSize;
  final FontWeight? fontWeight;
  final Color? textColor;
  final TextAlign? textAlignment;
  final bool? isOnInverseSurface;

  final int? maxLines;
  final bool? softWrap;
  final TextOverflow? overflow;

  TextStyle? _getBaseStyle(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    switch (size) {
      case DisplaySize.large:
        return textTheme.displayLarge;
      case DisplaySize.medium:
        return textTheme.displayMedium;
      case DisplaySize.small:
        return textTheme.displaySmall;
    }
  }

  @override
  Widget build(BuildContext context) {
    final baseStyle = _getBaseStyle(context);

    final style = baseStyle?.copyWith(
      fontSize: customFontSize ?? baseStyle.fontSize,
      fontWeight: fontWeight ?? baseStyle.fontWeight,
      color:
          textColor ??
          (isOnInverseSurface ?? false
              ? Theme.of(context).colorScheme.onInverseSurface
              : Theme.of(context).colorScheme.onSurface),
    );

    return Text(
      text,
      textAlign: textAlignment,
      style: style,
      overflow: overflow,
      maxLines: maxLines,
      softWrap: softWrap,
    );
  }
}

enum LabelSize { large, medium, small }

class LabelTextUtil extends StatelessWidget {
  const LabelTextUtil({
    super.key,
    required this.text,
    this.size = LabelSize.large,
    this.customFontSize,
    this.fontWeight,
    this.textColor,
    this.textAlignment,
    this.isOnInverseSurface,
    this.maxLines,
    this.softWrap,
    this.overflow,
  });

  final String text;
  final LabelSize size;
  final double? customFontSize;
  final FontWeight? fontWeight;
  final Color? textColor;
  final TextAlign? textAlignment;
  final bool? isOnInverseSurface;

  final int? maxLines;
  final bool? softWrap;
  final TextOverflow? overflow;

  TextStyle? _getBaseStyle(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    switch (size) {
      case LabelSize.large:
        return textTheme.labelLarge;
      case LabelSize.medium:
        return textTheme.labelMedium;
      case LabelSize.small:
        return textTheme.labelSmall;
    }
  }

  @override
  Widget build(BuildContext context) {
    final baseStyle = _getBaseStyle(context);

    final style = baseStyle?.copyWith(
      fontSize: customFontSize ?? baseStyle.fontSize,
      fontWeight: fontWeight ?? baseStyle.fontWeight,
      color:
          textColor ??
          (isOnInverseSurface ?? false
              ? Theme.of(context).colorScheme.onInverseSurface
              : Theme.of(context).colorScheme.onSurface),
    );

    return Text(
      text,
      textAlign: textAlignment,
      style: style,
      overflow: overflow,
      maxLines: maxLines,
      softWrap: softWrap,
    );
  }
}

enum TitleSize { large, medium, small }

class TitleTextUtil extends StatelessWidget {
  const TitleTextUtil({
    super.key,
    required this.text,
    this.size = TitleSize.large,
    this.customFontSize,
    this.fontWeight,
    this.textColor,
    this.textAlignment,
    this.isOnInverseSurface,
    this.maxLines,
    this.softWrap,
    this.overflow,
  });

  final String text;
  final TitleSize size;
  final double? customFontSize;
  final FontWeight? fontWeight;
  final Color? textColor;
  final TextAlign? textAlignment;
  final bool? isOnInverseSurface;

  final int? maxLines;
  final bool? softWrap;
  final TextOverflow? overflow;

  TextStyle? _getBaseStyle(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    switch (size) {
      case TitleSize.large:
        return textTheme.titleLarge;
      case TitleSize.medium:
        return textTheme.titleMedium;
      case TitleSize.small:
        return textTheme.titleSmall;
    }
  }

  @override
  Widget build(BuildContext context) {
    final baseStyle = _getBaseStyle(context);

    final style = baseStyle?.copyWith(
      fontSize: customFontSize ?? baseStyle.fontSize,
      fontWeight: fontWeight ?? baseStyle.fontWeight,
      color:
          textColor ??
          (isOnInverseSurface ?? false
              ? Theme.of(context).colorScheme.onInverseSurface
              : Theme.of(context).colorScheme.onSurface),
    );

    return Text(
      text,
      textAlign: textAlignment,
      style: style,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
    );
  }
}
