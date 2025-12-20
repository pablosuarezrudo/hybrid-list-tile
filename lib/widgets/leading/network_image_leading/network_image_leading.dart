import 'package:flutter/material.dart';

import '../../../config/leading/network_image/network_image_leading_config.dart';
import '../../../theme/colors/custom_colors.dart';

class NetworkImageLeading extends StatelessWidget {
  final NetworkImageLeadingConfig config;

  const NetworkImageLeading({
    super.key,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    final borderWidth = config.borderWidth ?? 2.0;
    const imageSize = 50.0;
    final totalRadius = (imageSize / 2) + borderWidth;

    return CircleAvatar(
      radius: totalRadius,
      backgroundColor: config.borderColor ?? CustomColors.red,
      child: CircleAvatar(
        radius: imageSize / 2,
        backgroundColor: Colors.transparent,
        child: ClipOval(
          child: Image.network(
            config.url,
            width: imageSize,
            height: imageSize,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) {
                return child;
              } else {
                return Center(
                  child: CircularProgressIndicator(
                    color: config.loadingColor ?? CustomColors.white,
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded / (loadingProgress.expectedTotalBytes ?? 1)
                        : null,
                  ),
                );
              }
            },
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                config.errorIcon ?? Icons.error,
                size: 40,
                color: config.errorColor ?? CustomColors.white,
              );
            },
          ),
        ),
      ),
    );
  }
}
