import 'package:flutter/material.dart';

class LeadingConfig {
  final bool? isLeadingTwoLined;
  final bool? isLeadingIcon;
  final IconData? leadingIcon;
  final Color? leadingIconColor;
  final Color? leadingIconBackgroundColor;
  final String? leadingText;
  final Color? leadingTextColor;
  final String? leadingTextLineTwo;
  final Color? leadingColor;
  final String? imagefromNetwork;
  final Color? imagefromNetworkBorder;
  final Color? imagefromNetworkCircularProgressColor;
  final IconData? imagefromNetworkErrorIcon;
  final Color? imagefromNetworkErrorColor;
  final String? imageLeadingFromAsset;
  final Color? imageLeadingFromAssetBorder;
  final bool? isOutlined;
  final Color? outlinedColor;
  final Color? coloredBackgoundOutlineColor;

  const LeadingConfig({
    this.isLeadingTwoLined,
    this.isLeadingIcon,
    this.leadingIcon,
    this.leadingIconColor,
    this.leadingIconBackgroundColor,
    this.leadingText,
    this.leadingTextColor,
    this.leadingTextLineTwo,
    this.leadingColor,
    this.imagefromNetwork,
    this.imagefromNetworkBorder,
    this.imagefromNetworkCircularProgressColor,
    this.imagefromNetworkErrorIcon,
    this.imagefromNetworkErrorColor,
    this.imageLeadingFromAsset,
    this.imageLeadingFromAssetBorder,
    this.isOutlined,
    this.outlinedColor,
    this.coloredBackgoundOutlineColor,
  });
}
