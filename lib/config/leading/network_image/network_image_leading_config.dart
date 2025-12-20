import 'package:flutter/material.dart';

/// Configuration for network image-based leading widget.
///
/// Displays an image from a URL in a circular avatar with a customizable border.
///
/// Example:
/// ```dart
/// NetworkImageLeadingConfig(
///   url: 'https://example.com/avatar.jpg',
///   borderColor: Colors.blue,
///   borderWidth: 2.0,
/// )
/// ```
class NetworkImageLeadingConfig {
  /// URL of the image to display.
  ///
  /// Must not be empty.
  final String url;

  /// Color of the circular border around the image.
  final Color? borderColor;

  /// Width of the border in pixels.
  ///
  /// Must be non-negative if provided.
  /// Defaults to 2.0 if not specified.
  final double? borderWidth;

  /// Color of the loading indicator while the image loads.
  final Color? loadingColor;

  /// Icon to display if the image fails to load.
  final IconData? errorIcon;

  /// Color of the error icon.
  final Color? errorColor;

  /// Creates a [NetworkImageLeadingConfig].
  ///
  /// The [url] parameter is required and must not be empty.
  ///
  /// Throws an [AssertionError] if:
  /// - [url] is empty
  /// - [borderWidth] is negative
  const NetworkImageLeadingConfig({
    required this.url,
    this.borderColor,
    this.borderWidth,
    this.loadingColor,
    this.errorIcon,
    this.errorColor,
  })  : assert(url != '', 'url must not be empty'),
        assert(borderWidth == null || borderWidth >= 0,
            'borderWidth must be non-negative if provided');
}
