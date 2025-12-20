import 'package:flutter/material.dart';

/// Configuration for the over-title row (top row of content).
///
/// Displays two text elements side-by-side:
/// - Left text (typically a label or category)
/// - Right text (typically a timestamp or status)
///
/// Example:
/// ```dart
/// OverTitleConfig(
///   left: 'CONTACT',
///   leftColor: Colors.grey,
///   leftFontSize: 10.0,
///   right: '2 min ago',
///   rightColor: Colors.blue,
/// )
/// ```
class OverTitleConfig {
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

  /// Left padding for the left text.
  ///
  /// Useful for aligning left text with the title below.
  /// Must be non-negative if provided.
  final double? leftPadding;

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

  /// Creates an [OverTitleConfig].
  ///
  /// Throws an [AssertionError] if:
  /// - [leftFontSize] or [rightFontSize] is not positive
  /// - [leftPadding] is negative
  const OverTitleConfig({
    this.left,
    this.leftColor,
    this.leftBold,
    this.leftOverflow,
    this.leftFontSize,
    this.leftPadding,
    this.right,
    this.rightColor,
    this.rightBold,
    this.rightOverflow,
    this.rightFontSize,
  })  : assert(leftFontSize == null || leftFontSize > 0,
            'leftFontSize must be greater than 0 if provided'),
        assert(rightFontSize == null || rightFontSize > 0,
            'rightFontSize must be greater than 0 if provided'),
        assert(leftPadding == null || leftPadding >= 0,
            'leftPadding must be non-negative if provided');
}
