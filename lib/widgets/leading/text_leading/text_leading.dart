import 'package:flutter/material.dart';

import '../../../config/leading_config.dart';
import '../../../theme/colors/custom_colors.dart';
import '../../../theme/styles/custom_text_styles.dart';

class TextLeading extends StatelessWidget {
  final LeadingConfig config;

  const TextLeading({
    super.key,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      decoration: config.isOutlined != null ? _needsOutlinedCircle() : _coloredCircle(),
      child: config.isLeadingTwoLined != null
          ? _needsTwoLinedTextInCircle()
          : config.isLeadingIcon != null
              ? _needsIconCirclePainted()
              : _textOneLinedCircle(),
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

  Widget _needsTwoLinedTextInCircle() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          fit: FlexFit.tight,
          child: Text(config.leadingText ?? '', style: CustomTextStyles.outlinedBall),
        ),
        Flexible(
          fit: FlexFit.tight,
          child: Text(config.leadingTextLineTwo ?? '', style: CustomTextStyles.outlinedBall),
        ),
      ],
    );
  }

  Widget _needsIconCirclePainted() {
    return Icon(config.leadingIcon!, color: config.leadingIconColor);
  }

  Widget _textOneLinedCircle() {
    return Center(
      child: Text(
        config.leadingText ?? '',
        style: config.isOutlined != null && config.leadingTextColor != null
            ? CustomTextStyles.outlinedBall.copyWith(color: config.leadingTextColor)
            : CustomTextStyles.filledBall,
      ),
    );
  }
}
