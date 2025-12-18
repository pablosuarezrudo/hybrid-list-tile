import 'package:flutter/material.dart';

import '../../../config/content_config.dart';
import '../../../config/leading_config.dart';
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
      visible: config.underSubtitleLeft != null || config.underSubtitleRight != null,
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
          left: leadingConfig?.isLeadingIcon != null && leadingConfig?.imagefromNetwork != null ? 0 : 10,
          top: 5,
          right: 10,
        ),
        child: Text(
          config.underSubtitleLeft ?? '',
          maxLines: 1,
          overflow: config.underSubtitleLeftOverflow,
          style: CustomTextStyles.customListTileUnderSubtitleLeftColor(
            config.underSubtitleLeftColor,
            config.underSubtitleLeftBold,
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
          config.underSubtitleRight ?? '',
          maxLines: 1,
          overflow: config.underSubtitleRightOverflow,
          style: config.underSubtitleRightColor != null && config.underSubtitleRightBold != null
              ? CustomTextStyles.customListTileUnderSubtitleRightColor(
                  config.underSubtitleRightColor!,
                  config.underSubtitleRightBold!,
                )
              : CustomTextStyles.caption,
        ),
      ),
    );
  }
}
