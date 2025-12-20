import 'package:flutter/material.dart';

/// Configuration for the subtitle section of content.
///
/// The subtitle is secondary text displayed below the title.
///
/// Example:
/// ```dart
/// SubtitleConfig(
///   text: 'Senior Flutter Developer',
///   color: Colors.grey,
///   fontSize: 14.0,
/// )
/// ```
class SubtitleConfig {
  /// The subtitle text to display.
  final String? text;

  /// Color of the subtitle text.
  final Color? color;

  /// Whether the subtitle should be bold.
  final bool? bold;

  /// Whether the subtitle can span two lines.
  ///
  /// When true, subtitle can wrap to a second line.
  /// Use with [overflow] to control truncation behavior.
  final bool? needsTwoLined;

  /// How visual overflow should be handled.
  ///
  /// Common values: [TextOverflow.ellipsis], [TextOverflow.fade], [TextOverflow.clip]
  final TextOverflow? overflow;

  /// Font size for the subtitle text.
  ///
  /// Must be greater than 0 if provided.
  final double? fontSize;

  /// Creates a [SubtitleConfig].
  ///
  /// Throws an [AssertionError] if [fontSize] is not positive.
  const SubtitleConfig({
    this.text,
    this.color,
    this.bold,
    this.needsTwoLined,
    this.overflow,
    this.fontSize,
  }) : assert(fontSize == null || fontSize > 0,
            'fontSize must be greater than 0 if provided');
}
