import 'package:flutter/material.dart';

import '../../config/content/content_config.dart';
import '../../config/leading/leading_config.dart';
import 'over_title_row/over_title_row.dart';
import 'subtitle_widget/subtitle_widget.dart';
import 'title_widget/title_widget.dart';
import 'under_subtitle_row/under_subtitle_row.dart';

class ContentWidget extends StatelessWidget {
  final ContentConfig? config;
  final LeadingConfig? leadingConfig;

  const ContentWidget({
    super.key,
    this.config,
    this.leadingConfig,
  });

  @override
  Widget build(BuildContext context) {
    if (config == null) return const SizedBox.shrink();

    return Expanded(
      child: Column(
        children: [
          OverTitleRow(
            config: config!,
            leadingConfig: leadingConfig,
          ),
          TitleWidget(
            config: config!,
            leadingConfig: leadingConfig,
          ),
          SubtitleWidget(
            config: config!,
            leadingConfig: leadingConfig,
          ),
          UnderSubtitleRow(
            config: config!,
            leadingConfig: leadingConfig,
          ),
        ],
      ),
    );
  }
}
