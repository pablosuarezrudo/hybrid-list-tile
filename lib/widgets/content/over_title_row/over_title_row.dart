import 'package:flutter/material.dart';

import '../../../config/content_config.dart';
import '../../../config/leading_config.dart';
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
      visible: config.overTitleLeft != null,
      child: Expanded(
        child: Container(
          margin: EdgeInsets.only(
            left: leadingConfig?.leadingText == null &&
                    config.underSubtitleLeft == null &&
                    config.underSubtitleRight == null
                ? 0
                : 10,
            bottom: 0,
            right: config.overTitleRight == null ? 0 : 10,
          ),
          child: Text(
            config.overTitleLeft ?? '',
            maxLines: 1,
            overflow: config.overTitleLeftOverflow,
            style: config.overTitleLeftColor != null
                ? CustomTextStyles.caption.override(
                    color: config.overTitleLeftColor,
                    fontWeight: config.overTitleLeftBold != null ? FontWeight.bold : FontWeight.normal,
                  )
                : CustomTextStyles.caption,
          ),
        ),
      ),
    );
  }

  Widget _overTitleRight() {
    return Visibility(
      visible: config.overTitleRight != null,
      child: Expanded(
        child: Container(
          margin: EdgeInsets.only(
            left: leadingConfig?.leadingText == null &&
                    config.underSubtitleLeft == null &&
                    config.underSubtitleRight == null
                ? 0
                : 10,
            bottom: 0,
          ),
          child: Text(
            config.overTitleRight ?? '',
            maxLines: 1,
            overflow: config.overTitleRightOverflow,
            style: config.overTitleRightColor != null
                ? CustomTextStyles.caption.override(
                    color: config.overTitleRightColor,
                    fontWeight: config.overTitleRightBold != null ? FontWeight.bold : FontWeight.normal,
                  )
                : CustomTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
