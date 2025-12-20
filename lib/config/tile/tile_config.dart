import 'package:flutter/material.dart';

/// Configuration for the overall appearance of a [HybridListTile].
///
/// This class controls tile-level properties including padding, colors, borders, and more.
///
/// Example:
/// ```dart
/// TileConfig(
///   padding: EdgeInsets.all(16),
///   contentPadding: EdgeInsets.all(12),
///   backgroundColor: Colors.blue,
///   borderRadius: 12.0,
/// )
/// ```
class TileConfig {
  /// External padding around the entire tile.
  ///
  /// Defaults to [EdgeInsets.zero] if not provided.
  final EdgeInsets? padding;

  /// Internal padding for the tile's content.
  ///
  /// This controls spacing inside the tile between the border and the content.
  /// Defaults to [EdgeInsets.zero] if not provided.
  final EdgeInsets? contentPadding;

  /// Background color of the tile.
  ///
  /// Defaults to grey if not provided.
  final Color? backgroundColor;

  /// Color of the splash/ripple effect when the tile is pressed.
  ///
  /// Only visible when the tile has an onPressed callback.
  /// Defaults to grey if not provided.
  final Color? splashColor;

  /// Color of the tile's border.
  ///
  /// If null, no border is displayed.
  final Color? borderColor;

  /// Radius for rounded corners of the tile.
  ///
  /// Must be non-negative if provided.
  /// If null, corners will be square (radius = 0).
  final double? borderRadius;

  /// Creates a [TileConfig].
  ///
  /// All parameters are optional. If not provided, sensible defaults will be used.
  ///
  /// Throws an [AssertionError] if [borderRadius] is negative.
  const TileConfig({
    this.padding,
    this.contentPadding,
    this.backgroundColor,
    this.splashColor,
    this.borderColor,
    this.borderRadius,
  }) : assert(borderRadius == null || borderRadius >= 0,
            'borderRadius must be non-negative if provided');
}
