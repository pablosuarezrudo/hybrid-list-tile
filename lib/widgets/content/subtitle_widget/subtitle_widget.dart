import 'package:flutter/material.dart';

import '../../../config/content/content_config.dart';
import '../../../config/leading/leading_config.dart';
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
      visible: config.subtitle?.text != null,
      child: Wrap(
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
              top: 5,
            ),
            child: Text(
              config.subtitle?.text ?? '',
              overflow: config.subtitle?.overflow,
              maxLines: config.subtitle?.needsTwoLined != null ? 2 : 1,
              style: config.subtitle?.color != null
                  ? CustomTextStyles.subtitleTile.override(
                      color: config.subtitle?.color,
                      fontWeight: config.subtitle?.bold == true
                          ? FontWeight.bold
                          : FontWeight.normal,
                      fontSize: config.subtitle?.fontSize,
                    )
                  : CustomTextStyles.subtitleTile.override(
                      fontSize: config.subtitle?.fontSize,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
