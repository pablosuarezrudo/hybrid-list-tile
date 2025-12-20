import 'package:flutter/material.dart';

import '../../../config/content/content_config.dart';
import '../../../config/leading/leading_config.dart';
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
            left: leadingConfig?.text == null &&
                    leadingConfig?.icon == null &&
                    config.underSubtitle?.left == null &&
                    config.underSubtitle?.right == null
                ? 0
                : 10,
            top: config.overTitle?.left == null &&
                    config.overTitle?.right == null
                ? 0
                : 5,
          ),
          child: Text(
            config.title?.text ?? '',
            overflow: config.title?.overflow,
            maxLines: config.title?.needsTwoLined != null ? 2 : 1,
            style: config.title != null
                ? CustomTextStyles.titleTile.override(
                    color: config.title?.color,
                    fontWeight: config.title?.bold == true
                        ? FontWeight.bold
                        : FontWeight.normal,
                    fontSize: config.title?.fontSize,
                  )
                : CustomTextStyles.titleTile,
          ),
        ),
      ],
    );
  }
}
