import 'package:flutter/material.dart';

import '../../../config/leading_config.dart';
import '../../../theme/colors/custom_colors.dart';

class NetworkImageLeading extends StatelessWidget {
  final LeadingConfig config;

  const NetworkImageLeading({
    super.key,
    required this.config,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 30,
      backgroundColor: config.imagefromNetworkBorder ?? CustomColors.red,
      child: ClipOval(
        child: Image.network(
          config.imagefromNetwork!,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) {
              return child;
            } else {
              return Center(
                child: CircularProgressIndicator(
                  color: config.imagefromNetworkCircularProgressColor ?? CustomColors.white,
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded / (loadingProgress.expectedTotalBytes ?? 1)
                      : null,
                ),
              );
            }
          },
          errorBuilder: (context, error, stackTrace) {
            return Icon(
              config.imagefromNetworkErrorIcon ?? Icons.error,
              size: 40,
              color: config.imagefromNetworkErrorColor ?? CustomColors.white,
            );
          },
        ),
      ),
    );
  }
}
