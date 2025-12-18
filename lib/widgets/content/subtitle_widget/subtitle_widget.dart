import 'package:flutter/material.dart';

import '../../../config/content_config.dart';
import '../../../config/leading_config.dart';
import '../../../theme/styles/custom_text_styles.dart';

class SubtitleWidget extends StatelessWidget {
  final ContentConfig config;
  final LeadingConfig? leadingConfig;

  const SubtitleWidget({
    super.key,
    required this.config,
    this.leadingConfig,
  });

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: config.subtitle != null,
      child: Wrap(
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.only(
              left: leadingConfig?.leadingText == null &&
                      leadingConfig?.leadingIcon == null &&
                      config.underSubtitleLeft == null &&
                      config.underSubtitleRight == null
                  ? 0
                  : 10,
              top: 5,
            ),
            child: Text(
              config.subtitle ?? '',
              overflow: config.subtitleOverFlow,
              maxLines: config.needsSubtitleTwoLined != null ? 2 : 1,
              style: config.subtitleColor != null
                  ? CustomTextStyles.subtitleTile.override(
                      color: config.subtitleColor,
                      fontWeight: config.subtitleBold == true ? FontWeight.bold : FontWeight.normal,
                    )
                  : CustomTextStyles.subtitleTile,
            ),
          ),
        ],
      ),
    );
  }
}
