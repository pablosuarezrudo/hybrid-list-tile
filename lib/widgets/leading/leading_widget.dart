import 'package:flutter/material.dart';

import '../../config/leading/leading_config.dart';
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

    if (config!.networkImage != null) {
      return NetworkImageLeading(config: config!.networkImage!);
    }

    if (config!.assetImage != null) {
      return AssetImageLeading(config: config!.assetImage!);
    }

    if (config!.text != null) {
      return TextLeading(config: config!.text!);
    }

    if (config!.icon != null) {
      return IconLeading(config: config!.icon!);
    }

    return Container();
  }
}
