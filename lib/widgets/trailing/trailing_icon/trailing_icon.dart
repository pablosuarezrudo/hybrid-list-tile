import 'package:flutter/material.dart';

import '../../../config/trailing_config.dart';
import '../../../theme/colors/custom_colors.dart';
import '../../../theme/styles/custom_text_styles.dart';

class TrailingIcon extends StatelessWidget {
  final TrailingConfig? config;

  const TrailingIcon({
    super.key,
    this.config,
  });

  @override
  Widget build(BuildContext context) {
    if (config == null || config!.trailingIcon == null) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(left: 8.0),
      child: Icon(
        config!.trailingIcon,
        size: config!.trailingIconSize ?? CustomTextStyles.defaultTrailingIconSize,
        color: config!.trailingIconColor ?? CustomColors.primary,
      ),
    );
  }
}
