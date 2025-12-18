import 'package:flutter/material.dart';

import 'config/content_config.dart';
import 'config/leading_config.dart';
import 'config/tile_config.dart';
import 'config/trailing_config.dart';
import 'theme/colors/custom_colors.dart';
import 'widgets/content/content_widget.dart';
import 'widgets/leading/leading_widget.dart';
import 'widgets/trailing/trailing_icon/trailing_icon.dart';

class HybridListTile extends StatelessWidget {
  final TileConfig? tileConfig;
  final LeadingConfig? leadingConfig;
  final ContentConfig? contentConfig;
  final TrailingConfig? trailingConfig;
  final Function? onPressed;

  const HybridListTile({
    super.key,
    this.tileConfig,
    this.leadingConfig,
    this.contentConfig,
    this.trailingConfig,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: tileConfig?.padding ?? EdgeInsets.zero,
      child: MaterialButton(
        splashColor: tileConfig?.splashColor ?? CustomColors.grey300,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: tileConfig?.borderColor ?? CustomColors.transparent),
          borderRadius: BorderRadius.all(
            Radius.circular(tileConfig?.borderRadius ?? 0),
          ),
        ),
        color: tileConfig?.backgroundColor ?? CustomColors.grey400,
        onPressed: () {
          if (onPressed != null) onPressed!();
        },
        child: Container(
          width: MediaQuery.of(context).size.width,
          padding: const EdgeInsets.only(top: 16.0, bottom: 16.0),
          child: Row(
            children: [
              LeadingWidget(config: leadingConfig),
              ContentWidget(
                config: contentConfig,
                leadingConfig: leadingConfig,
              ),
              TrailingIcon(config: trailingConfig),
            ],
          ),
        ),
      ),
    );
  }
}
