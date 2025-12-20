import 'package:flutter/material.dart';

/// Configuration for the title section of content.
///
/// The title is the primary text displayed in the content area.
///
/// Example:
/// ```dart
/// TitleConfig(
///   text: 'John Doe',
///   color: Colors.black,
///   bold: true,
///   fontSize: 16.0,
/// )
/// ```
class TitleConfig {
  /// The title text to display.
  final String? text;

  /// Color of the title text.
  final Color? color;

  /// Whether the title should be bold.
  final bool? bold;

  /// Whether the title can span two lines.
  ///
  /// When true, title can wrap to a second line.
  /// Use with [overflow] to control truncation behavior.
  final bool? needsTwoLined;

  /// How visual overflow should be handled.
  ///
  /// Common values: [TextOverflow.ellipsis], [TextOverflow.fade], [TextOverflow.clip]
  final TextOverflow? overflow;

  /// Font size for the title text.
  ///
  /// Must be greater than 0 if provided.
  final double? fontSize;

  /// Creates a [TitleConfig].
  ///
  /// Throws an [AssertionError] if [fontSize] is not positive.
  const TitleConfig({
    this.text,
    this.color,
    this.bold,
    this.needsTwoLined,
    this.overflow,
    this.fontSize,
  }) : assert(fontSize == null || fontSize > 0,
            'fontSize must be greater than 0 if provided');
}
