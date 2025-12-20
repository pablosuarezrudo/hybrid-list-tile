import 'package:flutter/material.dart';

import 'text/text_leading_config.dart';
import 'icon/icon_leading_config.dart';
import 'network_image/network_image_leading_config.dart';
import 'asset_image/asset_image_leading_config.dart';

/// Configuration for the leading section of a [HybridListTile].
///
/// The leading section appears on the left side of the tile and can be one of four types:
/// - Text: Display text (single or two lines)
/// - Icon: Display an icon
/// - Network Image: Display an image from a URL
/// - Asset Image: Display an image from assets
///
/// Only ONE of [text], [icon], [networkImage], or [assetImage] should be provided.
///
/// Example:
/// ```dart
/// LeadingConfig(
///   icon: IconLeadingConfig(
///     icon: Icons.person,
///     color: Colors.blue,
///   ),
/// )
/// ```
class LeadingConfig {
  /// Configuration for text-based leading widget.
  ///
  /// When provided, displays text in a circular avatar.
  /// Cannot be used with [icon], [networkImage], or [assetImage].
  final TextLeadingConfig? text;

  /// Configuration for icon-based leading widget.
  ///
  /// When provided, displays an icon in a circular avatar.
  /// Cannot be used with [text], [networkImage], or [assetImage].
  final IconLeadingConfig? icon;

  /// Configuration for network image-based leading widget.
  ///
  /// When provided, displays an image from a URL in a circular avatar.
  /// Cannot be used with [text], [icon], or [assetImage].
  final NetworkImageLeadingConfig? networkImage;

  /// Configuration for asset image-based leading widget.
  ///
  /// When provided, displays an image from assets in a circular avatar.
  /// Cannot be used with [text], [icon], or [networkImage].
  final AssetImageLeadingConfig? assetImage;

  /// Whether the leading widget should have an outlined border.
  final bool? isOutlined;

  /// Color of the outline border when [isOutlined] is true.
  final Color? outlinedColor;

  /// Color of the outline when the leading has a colored background.
  final Color? coloredBackgroundOutlineColor;

  /// Background color for the leading widget.
  final Color? leadingColor;

  /// Creates a [LeadingConfig].
  ///
  /// Only one of [text], [icon], [networkImage], or [assetImage] should be provided.
  const LeadingConfig({
    this.text,
    this.icon,
    this.networkImage,
    this.assetImage,
    this.isOutlined,
    this.outlinedColor,
    this.coloredBackgroundOutlineColor,
    this.leadingColor,
  });
}
