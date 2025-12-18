import 'package:flutter/material.dart';

import '../../config/leading_config.dart';
import 'asset_image_leading/asset_image_leading.dart';
import 'icon_leading/icon_leading.dart';
import 'network_image_leading/network_image_leading.dart';
import 'text_leading/text_leading.dart';

class LeadingWidget extends StatelessWidget {
  final LeadingConfig? config;

  const LeadingWidget({
    super.key,
    this.config,
  });

  @override
  Widget build(BuildContext context) {
    if (config == null) return Container();

    if (config!.imagefromNetwork != null) {
      return NetworkImageLeading(config: config!);
    }

    if (config!.imageLeadingFromAsset != null) {
      return AssetImageLeading(config: config!);
    }

    if (config!.leadingText != null) {
      return TextLeading(config: config!);
    }

    if (config!.isLeadingIcon != null) {
      return IconLeading(config: config!);
    }

    return Container();
  }
}
