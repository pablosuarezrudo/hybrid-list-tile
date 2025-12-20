import 'package:flutter/material.dart';

/// Configuration for text-based leading widget.
///
/// Displays text in a circular avatar, optionally with two lines.
///
/// Example:
/// ```dart
/// TextLeadingConfig(
///   text: 'JD',
///   color: Colors.white,
///   isOutlined: true,
///   outlinedColor: Colors.blue,
/// )
/// ```
class TextLeadingConfig {
  /// The text to display.
  ///
  /// Must not be empty.
  final String text;

  /// Color of the text.
  final Color? color;

  /// Whether to display with an outlined circle border.
  ///
  /// Defaults to false.
  final bool isOutlined;

  /// Color of the outline border when [isOutlined] is true.
  final Color? outlinedColor;

  /// Background color of the leading circle.
  final Color? leadingColor;

  /// Color of the outline when background has a color.
  final Color? coloredBackgroundOutlineColor;

  /// Whether to display two lines of text.
  ///
  /// When true, [secondLineText] must be provided.
  /// Defaults to false.
  final bool isTwoLined;

  /// The second line of text when [isTwoLined] is true.
  ///
  /// Required when [isTwoLined] is true, ignored otherwise.
  final String? secondLineText;

  /// Font size for the text.
  ///
  /// Must be greater than 0 if provided.
  final double? fontSize;

  /// Spacing between lines when [isTwoLined] is true.
  ///
  /// Must be non-negative if provided.
  final double? lineSpacing;

  /// Creates a [TextLeadingConfig].
  ///
  /// The [text] parameter is required and must not be empty.
  ///
  /// When [isTwoLined] is true, [secondLineText] must be provided.
  ///
  /// Throws an [AssertionError] if:
  /// - [text] is empty
  /// - [isTwoLined] is true but [secondLineText] is null
  /// - [fontSize] is not positive
  /// - [lineSpacing] is negative
  const TextLeadingConfig({
    required this.text,
    this.color,
    this.isOutlined = false,
    this.outlinedColor,
    this.leadingColor,
    this.coloredBackgroundOutlineColor,
    this.isTwoLined = false,
    this.secondLineText,
    this.fontSize,
    this.lineSpacing,
  })  : assert(text != '', 'text must not be empty'),
        assert(isTwoLined ? secondLineText != null : true,
            'secondLineText must be provided when isTwoLined is true'),
        assert(fontSize == null || fontSize > 0,
            'fontSize must be greater than 0 if provided'),
        assert(lineSpacing == null || lineSpacing >= 0,
            'lineSpacing must be non-negative if provided');
}
