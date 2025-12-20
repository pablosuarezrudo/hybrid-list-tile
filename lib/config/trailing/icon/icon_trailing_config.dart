import 'package:flutter/material.dart';

/// Configuration for icon-based trailing widget.
///
/// Provides full control over icon appearance in the trailing section.
///
/// Example:
/// ```dart
/// IconTrailingConfig(
///   icon: Icons.favorite,
///   size: 28.0,
///   color: Colors.red,
/// )
/// ```
class IconTrailingConfig {
  /// The icon to display.
  final IconData icon;

  /// Size of the icon in pixels.
  final double? size;

  /// Color of the icon.
  final Color? color;

  /// Creates an [IconTrailingConfig].
  ///
  /// The [icon] parameter is required.
  const IconTrailingConfig({
    required this.icon,
    this.size,
    this.color,
  });
}
