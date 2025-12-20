import 'package:flutter/material.dart';

import '../../../config/content/content_config.dart';
import '../../../config/leading/leading_config.dart';
import '../../../theme/styles/custom_text_styles.dart';

class OverTitleRow extends StatelessWidget {
  final ContentConfig config;
  final LeadingConfig? leadingConfig;

  const OverTitleRow({
    super.key,
    required this.config,
    this.leadingConfig,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _overTitleLeft(),
        _overTitleRight(),
      ],
    );
  }

  Widget _overTitleLeft() {
    return Visibility(
      visible: config.overTitle?.left != null,
      child: Expanded(
        child: Padding(
          padding: EdgeInsets.only(left: config.overTitle?.leftPadding ?? 0),
          child: Text(
            config.overTitle?.left ?? '',
            maxLines: 1,
            overflow: config.overTitle?.leftOverflow,
            style: config.overTitle?.leftColor != null
                ? CustomTextStyles.caption.override(
                    color: config.overTitle?.leftColor,
                    fontWeight: config.overTitle?.leftBold != null
                        ? FontWeight.bold
                        : FontWeight.normal,
                    fontSize: config.overTitle?.leftFontSize,
                  )
                : CustomTextStyles.caption.override(
                    fontSize: config.overTitle?.leftFontSize,
                  ),
          ),
        ),
      ),
    );
  }

  Widget _overTitleRight() {
    return Visibility(
      visible: config.overTitle?.right != null,
      child: Text(
        config.overTitle?.right ?? '',
        maxLines: 1,
        overflow: config.overTitle?.rightOverflow,
        textAlign: TextAlign.end,
        style: config.overTitle?.rightColor != null
            ? CustomTextStyles.caption.override(
                color: config.overTitle?.rightColor,
                fontWeight: config.overTitle?.rightBold != null
                    ? FontWeight.bold
                    : FontWeight.normal,
                fontSize: config.overTitle?.rightFontSize,
              )
            : CustomTextStyles.caption.override(
                fontSize: config.overTitle?.rightFontSize,
              ),
      ),
    );
  }
}
