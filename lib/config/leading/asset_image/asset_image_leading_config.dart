import 'package:flutter/material.dart';

/// Configuration for asset image-based leading widget.
///
/// Displays an image from app assets in a circular avatar.
///
/// Example:
/// ```dart
/// AssetImageLeadingConfig(
///   assetPath: 'assets/images/avatar.png',
///   borderColor: Colors.blue,
/// )
/// ```
class AssetImageLeadingConfig {
  /// Path to the asset image.
  ///
  /// Must not be empty and should be a valid asset path
  /// defined in pubspec.yaml.
  final String assetPath;

  /// Color of the circular border around the image.
  final Color? borderColor;

  /// Creates an [AssetImageLeadingConfig].
  ///
  /// The [assetPath] parameter is required and must not be empty.
  ///
  /// Throws an [AssertionError] if [assetPath] is empty.
  const AssetImageLeadingConfig({
    required this.assetPath,
    this.borderColor,
  }) : assert(assetPath != '', 'assetPath must not be empty');
}
