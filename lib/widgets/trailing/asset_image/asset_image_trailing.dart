import 'package:flutter/material.dart';

import '../../../config/trailing/asset_image/asset_image_trailing_config.dart';
import '../../../theme/styles/custom_text_styles.dart';

class AssetImageTrailing extends StatelessWidget {
  final AssetImageTrailingConfig config;

  const AssetImageTrailing({
    super.key,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: Image.asset(
        config.assetPath,
        width: config.width ?? CustomTextStyles.defaultTrailingIconSize,
        height: config.height ?? CustomTextStyles.defaultTrailingIconSize,
        color: config.color,
      ),
    );
  }
}
