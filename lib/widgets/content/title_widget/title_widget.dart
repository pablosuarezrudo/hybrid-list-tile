import 'package:flutter/material.dart';

import '../../../config/content_config.dart';
import '../../../config/leading_config.dart';
import '../../../theme/styles/custom_text_styles.dart';

class TitleWidget extends StatelessWidget {
  final ContentConfig config;
  final LeadingConfig? leadingConfig;

  const TitleWidget({
    super.key,
    required this.config,
    this.leadingConfig,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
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
            top: config.overTitleLeft == null && config.overTitleRight == null ? 0 : 5,
          ),
          child: Text(
            config.title ?? '',
            overflow: config.titleOverFlow,
            maxLines: config.needsTitleTwoLined != null ? 2 : 1,
            style: config.title != null
                ? CustomTextStyles.titleTile.override(
                    color: config.titleColor,
                    fontWeight: config.titleBold == true ? FontWeight.bold : FontWeight.normal,
                  )
                : CustomTextStyles.titleTile,
          ),
        ),
      ],
    );
  }
}
