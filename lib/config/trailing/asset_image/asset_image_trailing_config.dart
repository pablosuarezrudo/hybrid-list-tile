import 'package:flutter/material.dart';

/// Configuration for asset image-based trailing widget.
///
/// Displays an image from app assets in the trailing section.
///
/// Example:
/// ```dart
/// AssetImageTrailingConfig(
///   assetPath: 'assets/icons/logo.png',
///   width: 36,
///   height: 36,
/// )
/// ```
class AssetImageTrailingConfig {
  /// Path to the asset image.
  ///
  /// Must not be empty and should be a valid asset path
  /// defined in pubspec.yaml.
  final String assetPath;

  /// Width of the image in pixels.
  final double? width;

  /// Height of the image in pixels.
  final double? height;

  /// Optional color filter to apply to the image.
  final Color? color;

  /// Creates an [AssetImageTrailingConfig].
  ///
  /// The [assetPath] parameter is required and must not be empty.
  ///
  /// Throws an [AssertionError] if [assetPath] is empty.
  const AssetImageTrailingConfig({
    required this.assetPath,
    this.width,
    this.height,
    this.color,
  }) : assert(assetPath != '', 'assetPath must not be empty');
}
