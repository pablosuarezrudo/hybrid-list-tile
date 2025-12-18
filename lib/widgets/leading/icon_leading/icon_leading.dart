import 'package:flutter/material.dart';

import '../../../config/leading_config.dart';
import '../../../theme/colors/custom_colors.dart';

class IconLeading extends StatelessWidget {
  final LeadingConfig config;

  const IconLeading({
    super.key,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      decoration: config.isOutlined != null ? _needsOutlinedCircle() : _coloredCircle(),
      child: Icon(config.leadingIcon!, color: config.leadingIconColor),
    );
  }

  BoxDecoration _needsOutlinedCircle() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(100),
      border: Border.all(
        width: 1.6,
        color: config.outlinedColor ?? CustomColors.primary,
      ),
    );
  }

  BoxDecoration _coloredCircle() {
    return BoxDecoration(
      shape: BoxShape.circle,
      color: config.leadingColor,
      border: config.coloredBackgoundOutlineColor != null
          ? Border.all(width: 1.6, color: config.coloredBackgoundOutlineColor!)
          : null,
    );
  }
}
