import 'package:flutter/material.dart';

import 'icon/icon_trailing_config.dart';
import 'asset_image/asset_image_trailing_config.dart';

/// Configuration for the trailing section of a [HybridListTile].
///
/// The trailing section appears on the right side of the tile.
/// You can use either:
/// - Simple icon (via [trailingIcon])
/// - Configured icon (via [icon])
/// - Asset image (via [assetImage])
///
/// Example:
/// ```dart
/// TrailingConfig(
///   trailingIcon: Icons.chevron_right,
///   trailingIconSize: 24.0,
///   trailingIconColor: Colors.grey,
/// )
/// ```
class TrailingConfig {
  /// Configuration for a fully customized icon trailing widget.
  ///
  /// Use this for more control over icon appearance.
  final IconTrailingConfig? icon;

  /// Configuration for an asset image trailing widget.
  ///
  /// Displays an image from app assets.
  final AssetImageTrailingConfig? assetImage;

  /// Simple icon to display (alternative to [icon]).
  ///
  /// Use this for basic icon display without extra configuration.
  final IconData? trailingIcon;

  /// Size of the trailing icon when using [trailingIcon].
  final double? trailingIconSize;

  /// Color of the trailing icon when using [trailingIcon].
  final Color? trailingIconColor;

  /// Creates a [TrailingConfig].
  ///
  /// You can provide either [trailingIcon], [icon], or [assetImage].
  const TrailingConfig({
    this.icon,
    this.assetImage,
    this.trailingIcon,
    this.trailingIconSize,
    this.trailingIconColor,
  });
}
