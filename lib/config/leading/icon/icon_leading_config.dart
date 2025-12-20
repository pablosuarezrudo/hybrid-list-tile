import 'package:flutter/material.dart';

/// Configuration for icon-based leading widget.
///
/// Displays an icon in a circular avatar.
///
/// Example:
/// ```dart
/// IconLeadingConfig(
///   icon: Icons.person,
///   color: Colors.white,
///   backgroundColor: Colors.blue,
/// )
/// ```
class IconLeadingConfig {
  /// The icon to display.
  final IconData icon;

  /// Color of the icon.
  final Color? color;

  /// Whether to display with an outlined circle border.
  ///
  /// Defaults to false.
  final bool isOutlined;

  /// Color of the outline border when [isOutlined] is true.
  final Color? outlinedColor;

  /// Background color of the icon's circle.
  final Color? backgroundColor;

  /// Alternative background color for the leading circle.
  final Color? leadingColor;

  /// Color of the outline when background has a color.
  final Color? coloredBackgroundOutlineColor;

  /// Creates an [IconLeadingConfig].
  ///
  /// The [icon] parameter is required.
  const IconLeadingConfig({
    required this.icon,
    this.color,
    this.isOutlined = false,
    this.outlinedColor,
    this.backgroundColor,
    this.leadingColor,
    this.coloredBackgroundOutlineColor,
  });
}
