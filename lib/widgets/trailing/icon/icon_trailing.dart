import 'package:flutter/material.dart';

import '../../../config/trailing/icon/icon_trailing_config.dart';
import '../../../theme/colors/custom_colors.dart';
import '../../../theme/styles/custom_text_styles.dart';

class IconTrailing extends StatelessWidget {
  final IconTrailingConfig config;

  const IconTrailing({
    super.key,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: Icon(
        config.icon,
        size: config.size ?? CustomTextStyles.defaultTrailingIconSize,
        color: config.color ?? CustomColors.primary,
      ),
    );
  }
}
