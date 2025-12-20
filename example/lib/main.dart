import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:hybrid_list_tile/config/content/content_config.dart';
import 'package:hybrid_list_tile/config/leading/leading_config.dart';
import 'package:hybrid_list_tile/config/leading/text/text_leading_config.dart';
import 'package:hybrid_list_tile/config/leading/icon/icon_leading_config.dart';
import 'package:hybrid_list_tile/config/leading/network_image/network_image_leading_config.dart';
import 'package:hybrid_list_tile/config/leading/asset_image/asset_image_leading_config.dart';
import 'package:hybrid_list_tile/config/content/over_title/over_title_config.dart';
import 'package:hybrid_list_tile/config/content/subtitle/subtitle_config.dart';
import 'package:hybrid_list_tile/config/tile/tile_config.dart';
import 'package:hybrid_list_tile/config/content/title/title_config.dart';
import 'package:hybrid_list_tile/config/trailing/trailing_config.dart';
import 'package:hybrid_list_tile/config/trailing/icon/icon_trailing_config.dart';
import 'package:hybrid_list_tile/config/trailing/asset_image/asset_image_trailing_config.dart';
import 'package:hybrid_list_tile/config/content/under_subtitle/under_subtitle_config.dart';
import 'package:hybrid_list_tile/hybrid_list_tile.dart';

import 'constants/constants.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hybrid List Tile Examples',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: Scaffold(
        backgroundColor: Colors.grey[100],
        appBar: AppBar(
          title: const Text('Hybrid List Tile Examples'),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.all(8.0),
          children: [
            // Example 1: Two-lined text leading with full content
            HybridListTile(
              tileConfig: const TileConfig(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                contentPadding: EdgeInsets.all(12),
                backgroundColor: Colors.indigo,
                borderRadius: 12.0,
              ),
              leadingConfig: const LeadingConfig(
                text: TextLeadingConfig(
                  text: 'JD',
                  color: Colors.white,
                  isOutlined: true,
                  outlinedColor: Colors.white,
                  fontSize: 16.0,
                ),
              ),
              contentConfig: const ContentConfig(
                overTitle: OverTitleConfig(
                  left: 'CONTACT',
                  leftColor: Colors.white70,
                  leftBold: false,
                  leftFontSize: 10.0,
                  leftPadding: 0,
                  right: '2 min ago',
                  rightColor: Colors.white60,
                  rightFontSize: 10.0,
                ),
                title: TitleConfig(
                  text: 'John Doe',
                  color: Colors.white,
                  bold: true,
                  fontSize: 16.0,
                ),
                subtitle: SubtitleConfig(
                  text: 'Hey! Are we still meeting tomorrow?',
                  color: Colors.white70,
                  fontSize: 14.0,
                  overflow: TextOverflow.ellipsis,
                ),
                underSubtitle: UnderSubtitleConfig(
                  left: 'Mobile',
                  leftColor: Colors.white60,
                  leftFontSize: 12.0,
                  right: 'Unread',
                  rightColor: Colors.lightBlueAccent,
                  rightBold: true,
                  rightFontSize: 12.0,
                ),
              ),
              trailingConfig: const TrailingConfig(
                trailingIcon: Icons.chevron_right,
                trailingIconSize: 24.0,
                trailingIconColor: Colors.white70,
              ),
              onPressed: () => log('Contact tile pressed'),
            ),

            // Example 2: Icon leading - Media player (Two-lined title)
            HybridListTile(
              tileConfig: const TileConfig(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                contentPadding: EdgeInsets.all(12),
                backgroundColor: Colors.deepPurple,
                borderRadius: 16.0,
              ),
              leadingConfig: const LeadingConfig(
                icon: IconLeadingConfig(
                  icon: Icons.music_note,
                  color: Colors.white,
                  backgroundColor: Colors.purpleAccent,
                ),
              ),
              contentConfig: const ContentConfig(
                overTitle: OverTitleConfig(
                  left: 'NOW PLAYING',
                  leftColor: Colors.white60,
                  leftFontSize: 10.0,
                  leftPadding: 0,
                  right: '3:45 / 5:55',
                  rightColor: Colors.white60,
                  rightFontSize: 10.0,
                ),
                title: TitleConfig(
                  text: 'Bohemian Rhapsody - The Ultimate Rock Masterpiece',
                  color: Colors.white,
                  bold: true,
                  fontSize: 16.0,
                  needsTwoLined: true,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: SubtitleConfig(
                  text: 'Queen • A Night at the Opera',
                  color: Colors.white70,
                  fontSize: 13.0,
                ),
                underSubtitle: UnderSubtitleConfig(
                  left: 'Rock',
                  leftColor: Colors.white60,
                  leftFontSize: 12.0,
                  right: '1975',
                  rightColor: Colors.white60,
                  rightFontSize: 12.0,
                ),
              ),
              trailingConfig: const TrailingConfig(
                trailingIcon: Icons.play_arrow,
                trailingIconSize: 32.0,
                trailingIconColor: Colors.white,
              ),
              onPressed: () => log('Music tile pressed'),
            ),

            // Example 3: Network image leading - User profile
            const HybridListTile(
              tileConfig: TileConfig(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                contentPadding: EdgeInsets.all(12),
                backgroundColor: Colors.blueAccent,
                borderRadius: 12.0,
              ),
              leadingConfig: LeadingConfig(
                networkImage: NetworkImageLeadingConfig(
                  url: Constants.imageUrl,
                  borderColor: Colors.white,
                  borderWidth: 4,
                ),
              ),
              contentConfig: ContentConfig(
                overTitle: OverTitleConfig(
                  left: 'DEVELOPER',
                  leftColor: Colors.white70,
                  leftFontSize: 10.0,
                  leftPadding: 10,
                  right: '● Online',
                  rightColor: Colors.lightGreenAccent,
                  rightBold: true,
                  rightFontSize: 10.0,
                ),
                title: TitleConfig(
                  text: 'Pablo Suárez',
                  color: Colors.white,
                  bold: true,
                  fontSize: 16.0,
                ),
                subtitle: SubtitleConfig(
                  text: 'Senior Flutter Developer',
                  color: Colors.white70,
                  fontSize: 13.0,
                ),
                underSubtitle: UnderSubtitleConfig(
                  left: 'Valencia',
                  leftColor: Colors.black,
                  leftFontSize: 12.0,
                  right: '5 years exp',
                  rightColor: Colors.white,
                  rightFontSize: 12.0,
                ),
              ),
              trailingConfig: TrailingConfig(
                trailingIcon: Icons.message,
                trailingIconSize: 24.0,
                trailingIconColor: Colors.white,
              ),
            ),

            // Example 4: Asset image leading - Product (Two-lined subtitle)
            const HybridListTile(
              tileConfig: TileConfig(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                contentPadding: EdgeInsets.all(12),
                backgroundColor: Colors.orange,
                borderRadius: 12.0,
              ),
              leadingConfig: LeadingConfig(
                assetImage: AssetImageLeadingConfig(
                  assetPath: 'assets/images/Flutter.png',
                  borderColor: Colors.white,
                ),
              ),
              contentConfig: ContentConfig(
                overTitle: OverTitleConfig(
                  left: 'FRAMEWORK',
                  leftColor: Colors.white70,
                  leftFontSize: 10.0,
                  leftPadding: 0,
                  right: 'v3.19.0',
                  rightColor: Colors.white60,
                  rightFontSize: 10.0,
                ),
                title: TitleConfig(
                  text: 'Flutter SDK',
                  color: Colors.white,
                  bold: true,
                  fontSize: 16.0,
                ),
                subtitle: SubtitleConfig(
                  text: 'Build beautiful, natively compiled applications for mobile, web, and desktop',
                  color: Colors.white70,
                  fontSize: 13.0,
                  needsTwoLined: true,
                  overflow: TextOverflow.ellipsis,
                ),
                underSubtitle: UnderSubtitleConfig(
                  left: 'Google',
                  leftColor: Colors.white60,
                  leftFontSize: 12.0,
                  right: 'Open Source',
                  rightColor: Colors.lightBlueAccent,
                  rightFontSize: 12.0,
                ),
              ),
              trailingConfig: TrailingConfig(
                trailingIcon: Icons.arrow_forward_ios,
                trailingIconSize: 20.0,
                trailingIconColor: Colors.white70,
              ),
            ),

            // Example 5: Icon leading with outline - Settings
            const HybridListTile(
              tileConfig: TileConfig(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                contentPadding: EdgeInsets.all(12),
                backgroundColor: Colors.blueGrey,
                borderRadius: 12.0,
              ),
              leadingConfig: LeadingConfig(
                icon: IconLeadingConfig(
                  icon: Icons.settings,
                  color: Colors.white,
                  isOutlined: true,
                  outlinedColor: Colors.white,
                ),
              ),
              contentConfig: ContentConfig(
                title: TitleConfig(
                  text: 'Application Settings',
                  color: Colors.white,
                  bold: true,
                  fontSize: 16.0,
                ),
                subtitle: SubtitleConfig(
                  text: 'Manage preferences and configurations',
                  color: Colors.white70,
                  fontSize: 13.0,
                ),
              ),
              trailingConfig: TrailingConfig(
                trailingIcon: Icons.tune,
                trailingIconSize: 24.0,
                trailingIconColor: Colors.white70,
              ),
            ),

            // Example 6: Two-lined text leading - Notification
            const HybridListTile(
              tileConfig: TileConfig(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                contentPadding: EdgeInsets.all(12),
                backgroundColor: Colors.red,
                borderRadius: 12.0,
              ),
              leadingConfig: LeadingConfig(
                text: TextLeadingConfig(
                  text: '12',
                  color: Colors.white,
                  isTwoLined: true,
                  secondLineText: 'NEW',
                  isOutlined: false,
                  leadingColor: Colors.redAccent,
                  coloredBackgroundOutlineColor: Colors.white,
                  fontSize: 12.0,
                  lineSpacing: 2.0,
                ),
              ),
              contentConfig: ContentConfig(
                overTitle: OverTitleConfig(
                  left: 'NOTIFICATIONS',
                  leftColor: Colors.white70,
                  leftFontSize: 10.0,
                  leftPadding: 0,
                  right: 'Just now',
                  rightColor: Colors.yellowAccent,
                  rightBold: true,
                  rightFontSize: 10.0,
                ),
                title: TitleConfig(
                  text: 'Unread Messages',
                  color: Colors.white,
                  bold: true,
                  fontSize: 16.0,
                ),
                subtitle: SubtitleConfig(
                  text: 'You have 12 new messages to read',
                  color: Colors.white70,
                  fontSize: 13.0,
                ),
              ),
              trailingConfig: TrailingConfig(
                trailingIcon: Icons.notifications_active,
                trailingIconSize: 24.0,
                trailingIconColor: Colors.white,
              ),
            ),

            // Example 7: Colored icon background - Storage (Two-lined title and subtitle)
            const HybridListTile(
              tileConfig: TileConfig(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                contentPadding: EdgeInsets.all(12),
                backgroundColor: Colors.cyan,
                borderRadius: 12.0,
              ),
              leadingConfig: LeadingConfig(
                icon: IconLeadingConfig(
                  icon: Icons.cloud,
                  color: Colors.white,
                  backgroundColor: Colors.lightBlueAccent,
                  coloredBackgroundOutlineColor: Colors.white,
                ),
              ),
              contentConfig: ContentConfig(
                overTitle: OverTitleConfig(
                  left: 'STORAGE',
                  leftColor: Colors.white70,
                  leftFontSize: 10.0,
                  leftPadding: 0,
                  right: '45% Used',
                  rightColor: Colors.white70,
                  rightFontSize: 10.0,
                ),
                title: TitleConfig(
                  text: 'Cloud Storage Backup and Synchronization',
                  color: Colors.white,
                  bold: true,
                  fontSize: 16.0,
                  needsTwoLined: true,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: SubtitleConfig(
                  text: '45.2 GB used of 100 GB total capacity available',
                  color: Colors.white70,
                  fontSize: 13.0,
                  needsTwoLined: true,
                  overflow: TextOverflow.ellipsis,
                ),
                underSubtitle: UnderSubtitleConfig(
                  left: '54.8 GB free',
                  leftColor: Colors.lightGreenAccent,
                  leftBold: true,
                  leftFontSize: 12.0,
                  right: 'Google Drive',
                  rightColor: Colors.white60,
                  rightFontSize: 12.0,
                ),
              ),
              trailingConfig: TrailingConfig(
                trailingIcon: Icons.arrow_forward_ios,
                trailingIconSize: 20.0,
                trailingIconColor: Colors.white70,
              ),
            ),

            // Example 8: No leading - Simple tile
            const HybridListTile(
              tileConfig: TileConfig(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                contentPadding: EdgeInsets.all(16),
                backgroundColor: Colors.amber,
                borderRadius: 12.0,
              ),
              contentConfig: ContentConfig(
                overTitle: OverTitleConfig(
                  left: 'REMINDER',
                  leftColor: Colors.black54,
                  leftFontSize: 10.0,
                  leftPadding: 0,
                  right: 'Today, 3:00 PM',
                  rightColor: Colors.deepOrange,
                  rightBold: true,
                  rightFontSize: 10.0,
                ),
                title: TitleConfig(
                  text: 'Team Meeting',
                  color: Colors.black87,
                  bold: true,
                  fontSize: 16.0,
                ),
                subtitle: SubtitleConfig(
                  text: 'Discuss Q4 project roadmap',
                  color: Colors.black54,
                  fontSize: 13.0,
                ),
                underSubtitle: UnderSubtitleConfig(
                  left: 'Conference Room A',
                  leftColor: Colors.black54,
                  leftFontSize: 12.0,
                  right: '1 hour',
                  rightColor: Colors.black54,
                  rightFontSize: 12.0,
                ),
              ),
              trailingConfig: TrailingConfig(
                trailingIcon: Icons.event,
                trailingIconSize: 24.0,
                trailingIconColor: Colors.black54,
              ),
            ),

            // Example 9: Asset image trailing - Download
            const HybridListTile(
              tileConfig: TileConfig(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                contentPadding: EdgeInsets.all(12),
                backgroundColor: Colors.green,
                borderRadius: 12.0,
              ),
              leadingConfig: LeadingConfig(
                icon: IconLeadingConfig(
                  icon: Icons.file_download,
                  color: Colors.white,
                  backgroundColor: Colors.lightGreen,
                ),
              ),
              contentConfig: ContentConfig(
                overTitle: OverTitleConfig(
                  left: 'DOWNLOAD',
                  leftColor: Colors.white70,
                  leftFontSize: 10.0,
                  leftPadding: 0,
                  right: '✓ Complete',
                  rightColor: Colors.lightGreenAccent,
                  rightBold: true,
                  rightFontSize: 10.0,
                ),
                title: TitleConfig(
                  text: 'Flutter Project Package',
                  color: Colors.white,
                  bold: true,
                  fontSize: 16.0,
                ),
                subtitle: SubtitleConfig(
                  text: 'hybrid_list_tile_v2.0.0.zip',
                  color: Colors.white70,
                  fontSize: 13.0,
                ),
                underSubtitle: UnderSubtitleConfig(
                  left: '24.5 MB',
                  leftColor: Colors.white60,
                  leftFontSize: 12.0,
                  right: 'Just now',
                  rightColor: Colors.white60,
                  rightFontSize: 12.0,
                ),
              ),
              trailingConfig: TrailingConfig(
                assetImage: AssetImageTrailingConfig(
                  assetPath: 'assets/images/Flutter.png',
                  width: 36,
                  height: 36,
                ),
              ),
            ),

            // Example 10: Icon trailing config - Favorite
            const HybridListTile(
              tileConfig: TileConfig(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                contentPadding: EdgeInsets.all(12),
                backgroundColor: Colors.pink,
                borderRadius: 12.0,
              ),
              leadingConfig: LeadingConfig(
                icon: IconLeadingConfig(
                  icon: Icons.album,
                  color: Colors.white,
                  backgroundColor: Colors.pinkAccent,
                ),
              ),
              contentConfig: ContentConfig(
                overTitle: OverTitleConfig(
                  left: 'ALBUM',
                  leftColor: Colors.white70,
                  leftFontSize: 10.0,
                  leftPadding: 0,
                  right: 'Released 2024',
                  rightColor: Colors.white60,
                  rightFontSize: 10.0,
                ),
                title: TitleConfig(
                  text: 'Greatest Hits Collection',
                  color: Colors.white,
                  bold: true,
                  fontSize: 16.0,
                ),
                subtitle: SubtitleConfig(
                  text: 'Various Artists • 24 songs',
                  color: Colors.white70,
                  fontSize: 13.0,
                ),
                underSubtitle: UnderSubtitleConfig(
                  left: 'Pop & Rock',
                  leftColor: Colors.white60,
                  leftFontSize: 12.0,
                  right: '♥ Favorite',
                  rightColor: Colors.yellowAccent,
                  rightBold: true,
                  rightFontSize: 12.0,
                ),
              ),
              trailingConfig: TrailingConfig(
                icon: IconTrailingConfig(
                  icon: Icons.favorite,
                  size: 28.0,
                  color: Colors.yellowAccent,
                ),
              ),
            ),

            // Example 11: Minimal design - Email
            HybridListTile(
              tileConfig: const TileConfig(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                contentPadding: EdgeInsets.all(12),
                backgroundColor: Colors.white,
                borderColor: Colors.black12,
                borderRadius: 8.0,
              ),
              leadingConfig: const LeadingConfig(
                text: TextLeadingConfig(
                  text: 'GM',
                  color: Colors.blue,
                  isOutlined: true,
                  outlinedColor: Colors.blue,
                  fontSize: 16.0,
                ),
              ),
              contentConfig: const ContentConfig(
                title: TitleConfig(
                  text: 'Google Maps Team',
                  color: Colors.black87,
                  bold: true,
                  fontSize: 15.0,
                ),
                subtitle: SubtitleConfig(
                  text: 'New features in Maps - Check them out!',
                  color: Colors.black54,
                  fontSize: 13.0,
                  overflow: TextOverflow.ellipsis,
                ),
                underSubtitle: UnderSubtitleConfig(
                  right: '11:24 AM',
                  rightColor: Colors.black38,
                  rightFontSize: 12.0,
                ),
              ),
              trailingConfig: const TrailingConfig(
                trailingIcon: Icons.mail_outline,
                trailingIconSize: 20.0,
                trailingIconColor: Colors.black38,
              ),
              onPressed: () => log('Email tile pressed'),
            ),

            // Example 12: Compact design - Task
            const HybridListTile(
              tileConfig: TileConfig(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                backgroundColor: Colors.deepOrange,
                borderRadius: 8.0,
              ),
              leadingConfig: LeadingConfig(
                icon: IconLeadingConfig(
                  icon: Icons.check_circle_outline,
                  color: Colors.white,
                  isOutlined: true,
                  outlinedColor: Colors.white,
                ),
              ),
              contentConfig: ContentConfig(
                title: TitleConfig(
                  text: 'Complete code review',
                  color: Colors.white,
                  fontSize: 15.0,
                ),
                subtitle: SubtitleConfig(
                  text: 'Due tomorrow',
                  color: Colors.white70,
                  fontSize: 12.0,
                ),
              ),
              trailingConfig: TrailingConfig(
                trailingIcon: Icons.chevron_right,
                trailingIconSize: 20.0,
                trailingIconColor: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
