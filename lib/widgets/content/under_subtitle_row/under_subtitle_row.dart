import 'package:flutter/material.dart';

import '../../../config/content/content_config.dart';
import '../../../config/leading/leading_config.dart';
import '../../../theme/styles/custom_text_styles.dart';

class UnderSubtitleRow extends StatelessWidget {
  final ContentConfig config;
  final LeadingConfig? leadingConfig;

  const UnderSubtitleRow({
    super.key,
    required this.config,
    this.leadingConfig,
  });

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: config.underSubtitle?.left != null ||
          config.underSubtitle?.right != null,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _underSubtitleLeft(context),
          _underSubtitleRight(context),
        ],
      ),
    );
  }

  Widget _underSubtitleLeft(BuildContext context) {
    return Expanded(
      child: Container(
        width: MediaQuery.of(context).size.width / 2,
        margin: EdgeInsets.only(
          left:
              leadingConfig?.icon != null && leadingConfig?.networkImage != null
                  ? 0
                  : 10,
          top: 5,
          right: 10,
        ),
        child: Text(
          config.underSubtitle?.left ?? '',
          maxLines: 1,
          overflow: config.underSubtitle?.leftOverflow,
          style: config.underSubtitle?.leftColor != null
              ? CustomTextStyles.caption.override(
                  color: config.underSubtitle?.leftColor,
                  fontWeight: config.underSubtitle?.leftBold != null
                      ? FontWeight.bold
                      : FontWeight.normal,
                  fontSize: config.underSubtitle?.leftFontSize,
                )
              : CustomTextStyles.caption.override(
                  fontSize: config.underSubtitle?.leftFontSize,
                ),
        ),
      ),
    );
  }

  Widget _underSubtitleRight(BuildContext context) {
    return Expanded(
      child: Container(
        width: MediaQuery.of(context).size.width / 2,
        margin: const EdgeInsets.only(right: 10, top: 5),
        alignment: Alignment.centerRight,
        child: Text(
          config.underSubtitle?.right ?? '',
          maxLines: 1,
          overflow: config.underSubtitle?.rightOverflow,
          style: config.underSubtitle?.rightColor != null
              ? CustomTextStyles.caption.override(
                  color: config.underSubtitle?.rightColor,
                  fontWeight: config.underSubtitle?.rightBold != null
                      ? FontWeight.bold
                      : FontWeight.normal,
                  fontSize: config.underSubtitle?.rightFontSize,
                )
              : CustomTextStyles.caption.override(
                  fontSize: config.underSubtitle?.rightFontSize,
                ),
        ),
      ),
    );
  }
}
