import 'package:flutter/material.dart';

import '../colors/custom_colors.dart';

class CustomTextStyles {
  CustomTextStyles._();

  static const double defaultTitleSize = 20.0;
  static const double defaultSubtitleSize = 18.0;
  static const double defaultCaptionSize = 16.0;
  static const double defaultLeadingTextSize = 18.0;
  static const double defaultTrailingIconSize = 20.0;

  static TextStyle get titleTile {
    return const TextStyle(
        color: CustomColors.primary,
        fontSize: defaultTitleSize,
        fontWeight: FontWeight.w400);
  }

  static TextStyle get subtitleTile {
    return const TextStyle(
        color: CustomColors.secondary,
        fontSize: defaultSubtitleSize,
        fontWeight: FontWeight.w400);
  }

  static TextStyle get caption {
    return const TextStyle(
        color: CustomColors.secondary,
        fontSize: defaultCaptionSize,
        fontWeight: FontWeight.w400);
  }

  static TextStyle get outlinedBall {
    return const TextStyle(
        color: CustomColors.primary,
        fontSize: defaultLeadingTextSize,
        fontWeight: FontWeight.w400);
  }

  static TextStyle get filledBall {
    return const TextStyle(
        color: CustomColors.white,
        fontSize: defaultTitleSize,
        fontWeight: FontWeight.w400);
  }

  static TextStyle customListTileUnderSubtitleLeftColor(
      Color? color, bool? fontWeightBold) {
    return TextStyle(
      color: color ?? CustomColors.primary,
      fontSize: defaultCaptionSize,
      fontWeight: fontWeightBold != null ? FontWeight.bold : FontWeight.normal,
    );
  }

  static TextStyle customListTileUnderSubtitleRightColor(
      Color color, bool? fontWeightBold) {
    return TextStyle(
      color: color,
      fontSize: defaultCaptionSize,
      fontWeight: fontWeightBold! ? FontWeight.bold : FontWeight.normal,
    );
  }
}

extension TextStyleHelper on TextStyle {
  TextStyle get bold {
    return copyWith(fontWeight: FontWeight.bold);
  }

  TextStyle get italic {
    return copyWith(fontStyle: FontStyle.italic);
  }

  TextStyle letterSpace(double value) {
    return copyWith(letterSpacing: value);
  }

  TextStyle override({
    String? fontFamily,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    FontStyle? fontStyle,
  }) {
    return copyWith(
      fontFamily: fontFamily ?? this.fontFamily,
      color: color ?? this.color,
      fontSize: fontSize ?? this.fontSize,
      fontWeight: fontWeight ?? this.fontWeight,
      fontStyle: fontStyle ?? this.fontStyle,
    );
  }
}
