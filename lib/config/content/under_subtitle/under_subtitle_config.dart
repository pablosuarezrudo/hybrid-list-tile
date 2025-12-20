import 'package:flutter/material.dart';

/// Configuration for the under-subtitle row (bottom row of content).
///
/// Displays two text elements side-by-side:
/// - Left text (typically additional metadata or status)
/// - Right text (typically secondary information or tags)
///
/// Example:
/// ```dart
/// UnderSubtitleConfig(
///   left: 'Valencia',
///   leftColor: Colors.grey,
///   leftFontSize: 12.0,
///   right: '5 years exp',
///   rightColor: Colors.blue,
/// )
/// ```
class UnderSubtitleConfig {
  /// Text displayed on the left side.
  final String? left;

  /// Color of the left text.
  final Color? leftColor;

  /// Whether the left text should be bold.
  final bool? leftBold;

  /// How visual overflow should be handled for left text.
  final TextOverflow? leftOverflow;

  /// Font size for the left text.
  ///
  /// Must be greater than 0 if provided.
  final double? leftFontSize;

  /// Text displayed on the right side.
  final String? right;

  /// Color of the right text.
  final Color? rightColor;

  /// Whether the right text should be bold.
  final bool? rightBold;

  /// How visual overflow should be handled for right text.
  final TextOverflow? rightOverflow;

  /// Font size for the right text.
  ///
  /// Must be greater than 0 if provided.
  final double? rightFontSize;

  /// Creates an [UnderSubtitleConfig].
  ///
  /// Throws an [AssertionError] if [leftFontSize] or [rightFontSize] is not positive.
  const UnderSubtitleConfig({
    this.left,
    this.leftColor,
    this.leftBold,
    this.leftOverflow,
    this.leftFontSize,
    this.right,
    this.rightColor,
    this.rightBold,
    this.rightOverflow,
    this.rightFontSize,
  })  : assert(leftFontSize == null || leftFontSize > 0,
            'leftFontSize must be greater than 0 if provided'),
        assert(rightFontSize == null || rightFontSize > 0,
            'rightFontSize must be greater than 0 if provided');
}
