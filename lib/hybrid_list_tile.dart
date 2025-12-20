import 'package:flutter/material.dart';

import 'config/content/content_config.dart';
import 'config/leading/leading_config.dart';
import 'config/tile/tile_config.dart';
import 'config/trailing/trailing_config.dart';
import 'theme/colors/custom_colors.dart';
import 'widgets/content/content_widget.dart';
import 'widgets/leading/leading_widget.dart';
import 'widgets/trailing/trailing_widget.dart';

/// A highly customizable Flutter list tile widget with modular configuration.
///
/// [HybridListTile] provides a flexible way to create list items with:
/// - **Leading section**: Text, icons, or images on the left
/// - **Content section**: Up to 4 rows of text (over-title, title, subtitle, under-subtitle)
/// - **Trailing section**: Icons or images on the right
/// - **Tile configuration**: Padding, colors, borders, and more
///
/// ## Basic Usage
///
/// ```dart
/// HybridListTile(
///   contentConfig: ContentConfig(
///     title: TitleConfig(
///       text: 'John Doe',
///       color: Colors.black,
///       bold: true,
///     ),
///   ),
///   onPressed: () => print('Tapped'),
/// )
/// ```
///
/// ## Advanced Usage
///
/// ```dart
/// HybridListTile(
///   tileConfig: TileConfig(
///     padding: EdgeInsets.all(16),
///     backgroundColor: Colors.blue,
///     borderRadius: 12.0,
///   ),
///   leadingConfig: LeadingConfig(
///     networkImage: NetworkImageLeadingConfig(
///       url: 'https://example.com/avatar.jpg',
///       borderColor: Colors.white,
///     ),
///   ),
///   contentConfig: ContentConfig(
///     overTitle: OverTitleConfig(
///       left: 'DEVELOPER',
///       leftColor: Colors.white70,
///       right: 'Online',
///       rightColor: Colors.green,
///     ),
///     title: TitleConfig(
///       text: 'John Doe',
///       color: Colors.white,
///       bold: true,
///     ),
///     subtitle: SubtitleConfig(
///       text: 'Senior Flutter Developer',
///       color: Colors.white70,
///     ),
///   ),
///   trailingConfig: TrailingConfig(
///     trailingIcon: Icons.chevron_right,
///     trailingIconColor: Colors.white,
///   ),
///   onPressed: () => print('Profile tapped'),
/// )
/// ```
///
/// See also:
/// - [TileConfig] for tile-level customization
/// - [LeadingConfig] for leading widget configuration
/// - [ContentConfig] for content section configuration
/// - [TrailingConfig] for trailing widget configuration
class HybridListTile extends StatelessWidget {
  /// Configuration for overall tile appearance.
  ///
  /// Controls padding, background color, borders, and splash effects.
  final TileConfig? tileConfig;

  /// Configuration for the leading section (left side).
  ///
  /// Can display text, icons, or images.
  final LeadingConfig? leadingConfig;

  /// Configuration for the content section (center).
  ///
  /// Can include over-title, title, subtitle, and under-subtitle.
  final ContentConfig? contentConfig;

  /// Configuration for the trailing section (right side).
  ///
  /// Can display icons or images.
  final TrailingConfig? trailingConfig;

  /// Callback function when the tile is pressed.
  ///
  /// If null, the tile will not be clickable and won't show splash effects.
  final Function? onPressed;

  /// Creates a [HybridListTile].
  ///
  /// At least one of [leadingConfig], [contentConfig], or [trailingConfig]
  /// must be provided.
  ///
  /// Throws an [AssertionError] if all three configs are null.
  const HybridListTile({
    super.key,
    this.tileConfig,
    this.leadingConfig,
    this.contentConfig,
    this.trailingConfig,
    this.onPressed,
  }) : assert(
            leadingConfig != null ||
                contentConfig != null ||
                trailingConfig != null,
            'At least one of leadingConfig, contentConfig, or trailingConfig must be provided');

  @override
  Widget build(BuildContext context) {
    final buttonChild = Container(
      width: MediaQuery.of(context).size.width,
      padding: tileConfig?.contentPadding ?? EdgeInsets.zero,
      child: Row(
        children: [
          LeadingWidget(config: leadingConfig),
          ContentWidget(
            config: contentConfig,
            leadingConfig: leadingConfig,
          ),
          TrailingWidget(config: trailingConfig),
        ],
      ),
    );

    if (onPressed != null) {
      return Padding(
        padding: tileConfig?.padding ?? EdgeInsets.zero,
        child: MaterialButton(
          padding: EdgeInsets.zero,
          splashColor: tileConfig?.splashColor ?? CustomColors.grey300,
          shape: RoundedRectangleBorder(
            side: BorderSide(
                color: tileConfig?.borderColor ?? CustomColors.transparent),
            borderRadius: BorderRadius.all(
              Radius.circular(tileConfig?.borderRadius ?? 0),
            ),
          ),
          color: tileConfig?.backgroundColor ?? CustomColors.grey400,
          onPressed: () => onPressed!(),
          child: buttonChild,
        ),
      );
    } else {
      final borderColor = tileConfig?.borderColor;
      return Padding(
        padding: tileConfig?.padding ?? EdgeInsets.zero,
        child: Container(
          decoration: BoxDecoration(
            color: tileConfig?.backgroundColor ?? CustomColors.grey400,
            border: borderColor != null ? Border.all(color: borderColor) : null,
            borderRadius: BorderRadius.all(
              Radius.circular(tileConfig?.borderRadius ?? 0),
            ),
          ),
          child: buttonChild,
        ),
      );
    }
  }
}
