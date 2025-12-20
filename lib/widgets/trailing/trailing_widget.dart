import 'package:flutter/material.dart';

import '../../../config/trailing/trailing_config.dart';
import 'icon/icon_trailing.dart';
import 'asset_image/asset_image_trailing.dart';
import '../../../theme/colors/custom_colors.dart';
import '../../../theme/styles/custom_text_styles.dart';

class TrailingWidget extends StatelessWidget {
  final TrailingConfig? config;

  const TrailingWidget({
    super.key,
    this.config,
  });

  @override
  Widget build(BuildContext context) {
    if (config == null) {
      return const SizedBox.shrink();
    }

    if (config!.icon != null) {
      return IconTrailing(config: config!.icon!);
    }

    if (config!.assetImage != null) {
      return AssetImageTrailing(config: config!.assetImage!);
    }

    if (config!.trailingIcon != null) {
      return Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Icon(
          config!.trailingIcon,
          size: config!.trailingIconSize ??
              CustomTextStyles.defaultTrailingIconSize,
          color: config!.trailingIconColor ?? CustomColors.primary,
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
