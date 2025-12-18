import 'package:flutter/material.dart';

import '../../../config/leading_config.dart';
import '../../../theme/colors/custom_colors.dart';

class AssetImageLeading extends StatelessWidget {
  final LeadingConfig config;

  const AssetImageLeading({
    super.key,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 30.0,
      backgroundColor: config.imageLeadingFromAssetBorder ?? CustomColors.yellowAccent,
      child: CircleAvatar(
        radius: config.imageLeadingFromAssetBorder != null ? 28.0 : 30.0,
        backgroundImage: AssetImage(config.imageLeadingFromAsset!),
      ),
    );
  }
}
