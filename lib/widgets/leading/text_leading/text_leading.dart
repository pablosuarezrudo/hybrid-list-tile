import 'package:flutter/material.dart';

import '../../../config/leading/text/text_leading_config.dart';
import '../../../theme/colors/custom_colors.dart';
import '../../../theme/styles/custom_text_styles.dart';

class TextLeading extends StatelessWidget {
  final TextLeadingConfig config;

  const TextLeading({
    super.key,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      decoration: config.isOutlined ? _needsOutlinedCircle() : _coloredCircle(),
      child: config.isTwoLined
          ? _needsTwoLinedTextInCircle()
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
      border: config.coloredBackgroundOutlineColor != null
          ? Border.all(width: 1.6, color: config.coloredBackgroundOutlineColor!)
          : null,
    );
  }

  Widget _needsTwoLinedTextInCircle() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          config.text,
          style: config.color != null
              ? CustomTextStyles.outlinedBall
                  .copyWith(color: config.color, fontSize: config.fontSize)
              : CustomTextStyles.outlinedBall
                  .copyWith(fontSize: config.fontSize),
        ),
        SizedBox(height: config.lineSpacing ?? 0.0),
        Text(
          config.secondLineText ?? '',
          style: config.color != null
              ? CustomTextStyles.outlinedBall
                  .copyWith(color: config.color, fontSize: config.fontSize)
              : CustomTextStyles.outlinedBall
                  .copyWith(fontSize: config.fontSize),
        ),
      ],
    );
  }

  Widget _textOneLinedCircle() {
    return Center(
      child: Text(
        config.text,
        style: config.isOutlined && config.color != null
            ? CustomTextStyles.outlinedBall
                .copyWith(color: config.color, fontSize: config.fontSize)
            : config.isOutlined
                ? CustomTextStyles.outlinedBall
                    .copyWith(fontSize: config.fontSize)
                : CustomTextStyles.filledBall
                    .copyWith(fontSize: config.fontSize),
      ),
    );
  }
}
