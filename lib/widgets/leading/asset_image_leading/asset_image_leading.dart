import 'package:flutter/material.dart';

import '../../../config/leading/asset_image/asset_image_leading_config.dart';
import '../../../theme/colors/custom_colors.dart';

class AssetImageLeading extends StatelessWidget {
  final AssetImageLeadingConfig config;

  const AssetImageLeading({
    super.key,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 30.0,
      backgroundColor: config.borderColor ?? CustomColors.yellowAccent,
      child: CircleAvatar(
        radius: config.borderColor != null ? 28.0 : 30.0,
        backgroundImage: AssetImage(config.assetPath),
      ),
    );
  }
}
