![HybridListTile Header](https://raw.githubusercontent.com/rudoapps/hybrid-hub-vault/main/flutter/images/hybrid-list-tile/HybridListTile_img0.png)

# Hybrid List Tile

A highly customizable Flutter ListTile widget with modular configuration system for leading, content, and trailing sections.

## Version 2.0.0 - Major Update

**⚠️ Breaking Changes:** Version 2.0.0 introduces a complete API redesign. If you're upgrading from v1.x, please see the [Migration Guide](#migration-from-v1x-to-v20) section.

## Features

- **Modular Configuration System**: Organize tile properties with dedicated config objects
- **Flexible Leading Widget**: Support for text, icons, network images, and asset images
- **Rich Content Layout**: Configurable over-title, title, subtitle, and under-subtitle sections
- **Customizable Trailing**: Icons or asset images with flexible sizing
- **Type-Safe**: Strong typing with dedicated configuration classes
- **Highly Customizable**: Control colors, padding, borders, fonts, and more

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  hybrid_list_tile: ^2.0.0
```

Then run:

```bash
flutter pub get
```

## Architecture

The widget consists of **4 main components**:

1. **TileConfig** - Overall tile appearance (padding, colors, borders)
2. **LeadingConfig** - Leading widget configuration (text, icon, or image)
3. **ContentConfig** - Content sections (over-title, title, subtitle, under-subtitle)
4. **TrailingConfig** - Trailing widget configuration (icon or image)

## Basic Usage

### Simple Example

```dart
import 'package:hybrid_list_tile/hybrid_list_tile.dart';
import 'package:hybrid_list_tile/config/tile/tile_config.dart';
import 'package:hybrid_list_tile/config/content/content_config.dart';
import 'package:hybrid_list_tile/config/content/title/title_config.dart';

HybridListTile(
  contentConfig: ContentConfig(
    title: TitleConfig(
      text: 'Simple Title',
      color: Colors.black,
    ),
  ),
  onPressed: () {
    print('Tile pressed');
  },
)
```

## Configuration Guide

### TileConfig

Controls the overall appearance of the tile.

```dart
tileConfig: TileConfig(
  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  contentPadding: EdgeInsets.all(16),
  backgroundColor: Colors.white,
  splashColor: Colors.grey[300],
  borderColor: Colors.black,
  borderRadius: 12.0,
)
```

**Properties:**
- `padding`: External padding around the tile
- `contentPadding`: Internal padding for tile content
- `backgroundColor`: Tile background color
- `splashColor`: Splash effect color when pressed
- `borderColor`: Border color (transparent if null)
- `borderRadius`: Border radius (0 if null)

### LeadingConfig

Controls the leading section of the tile. Choose ONE of the following sub-configurations:

#### Text Leading

```dart
import 'package:hybrid_list_tile/config/leading/leading_config.dart';
import 'package:hybrid_list_tile/config/leading/text/text_leading_config.dart';

leadingConfig: LeadingConfig(
  text: TextLeadingConfig(
    text: 'AA',
    color: Colors.white,
    isTwoLined: true,
    secondLineText: 'PP',
    isOutlined: true,
    outlinedColor: Colors.blue,
    fontSize: 14.0,
    lineSpacing: 0.0,
  ),
)
```

#### Icon Leading

```dart
import 'package:hybrid_list_tile/config/leading/icon/icon_leading_config.dart';

leadingConfig: LeadingConfig(
  icon: IconLeadingConfig(
    icon: Icons.tv,
    color: Colors.blue,
    backgroundColor: Colors.white,
    isOutlined: true,
    outlinedColor: Colors.blue,
  ),
)
```

#### Network Image Leading

```dart
import 'package:hybrid_list_tile/config/leading/network_image/network_image_leading_config.dart';

leadingConfig: LeadingConfig(
  networkImage: NetworkImageLeadingConfig(
    url: 'https://example.com/image.jpg',
    borderColor: Colors.blue,
    loadingColor: Colors.grey,
    errorIcon: Icons.error,
    errorColor: Colors.red,
  ),
)
```

#### Asset Image Leading

```dart
import 'package:hybrid_list_tile/config/leading/asset_image/asset_image_leading_config.dart';

leadingConfig: LeadingConfig(
  assetImage: AssetImageLeadingConfig(
    assetPath: 'assets/images/avatar.png',
    borderColor: Colors.blue,
  ),
)
```

### ContentConfig

Controls the content sections of the tile.

```dart
import 'package:hybrid_list_tile/config/content/content_config.dart';
import 'package:hybrid_list_tile/config/content/over_title/over_title_config.dart';
import 'package:hybrid_list_tile/config/content/title/title_config.dart';
import 'package:hybrid_list_tile/config/content/subtitle/subtitle_config.dart';
import 'package:hybrid_list_tile/config/content/under_subtitle/under_subtitle_config.dart';

contentConfig: ContentConfig(
  overTitle: OverTitleConfig(
    left: 'Over Title Left',
    leftColor: Colors.grey,
    leftBold: true,
    leftFontSize: 10.0,
    right: 'Over Title Right',
    rightColor: Colors.blue,
  ),
  title: TitleConfig(
    text: 'Main Title',
    color: Colors.black,
    bold: true,
    fontSize: 16.0,
    needsTwoLined: true,
    overflow: TextOverflow.ellipsis,
  ),
  subtitle: SubtitleConfig(
    text: 'Subtitle text',
    color: Colors.grey[600],
    fontSize: 14.0,
    overflow: TextOverflow.ellipsis,
  ),
  underSubtitle: UnderSubtitleConfig(
    left: 'Under Subtitle Left',
    leftColor: Colors.grey,
    right: 'Under Subtitle Right',
    rightColor: Colors.blue,
  ),
)
```

### TrailingConfig

Controls the trailing section of the tile.

#### Icon Trailing

```dart
import 'package:hybrid_list_tile/config/trailing/trailing_config.dart';

trailingConfig: TrailingConfig(
  trailingIcon: Icons.arrow_forward_ios,
  trailingIconSize: 24,
  trailingIconColor: Colors.grey,
)
```

#### Asset Image Trailing (New in v2.0.0)

```dart
import 'package:hybrid_list_tile/config/trailing/asset_image/asset_image_trailing_config.dart';

trailingConfig: TrailingConfig(
  assetImage: AssetImageTrailingConfig(
    assetPath: 'assets/images/icon.png',
    width: 30,
    height: 30,
  ),
)
```

## Complete Examples

### Example 1: Contact - Text Leading with Full Content

<img src="https://raw.githubusercontent.com/rudoapps/hybrid-hub-vault/main/flutter/images/hybrid-list-tile/1.png" width="400" alt="Example 1">

```dart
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
)
```

### Example 2: Media Player - Icon Leading (Two-lined title)

<img src="https://raw.githubusercontent.com/rudoapps/hybrid-hub-vault/main/flutter/images/hybrid-list-tile/2.png" width="400" alt="Example 2">

```dart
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
)
```

### Example 3: User Profile - Network Image Leading

<img src="https://raw.githubusercontent.com/rudoapps/hybrid-hub-vault/main/flutter/images/hybrid-list-tile/3.png" width="400" alt="Example 3">

```dart
const HybridListTile(
  tileConfig: TileConfig(
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    contentPadding: EdgeInsets.all(12),
    backgroundColor: Colors.blueAccent,
    borderRadius: 12.0,
  ),
  leadingConfig: LeadingConfig(
    networkImage: NetworkImageLeadingConfig(
      url: 'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg',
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
)
```

### Example 4: Product - Asset Image Leading (Two-lined subtitle)

<img src="https://raw.githubusercontent.com/rudoapps/hybrid-hub-vault/main/flutter/images/hybrid-list-tile/4.png" width="400" alt="Example 4">

```dart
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
)
```

### Example 5: Settings - Icon Leading with Outline

<img src="https://raw.githubusercontent.com/rudoapps/hybrid-hub-vault/main/flutter/images/hybrid-list-tile/5.png" width="400" alt="Example 5">

```dart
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
)
```

### Example 6: Notifications - Two-lined Text Leading

<img src="https://raw.githubusercontent.com/rudoapps/hybrid-hub-vault/main/flutter/images/hybrid-list-tile/6.png" width="400" alt="Example 6">

```dart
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
)
```

### Example 7: Storage - Colored Icon Background (Two-lined title and subtitle)

<img src="https://raw.githubusercontent.com/rudoapps/hybrid-hub-vault/main/flutter/images/hybrid-list-tile/7.png" width="400" alt="Example 7">

```dart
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
)
```

### Example 8: Meeting - No Leading

<img src="https://raw.githubusercontent.com/rudoapps/hybrid-hub-vault/main/flutter/images/hybrid-list-tile/8.png" width="400" alt="Example 8">

```dart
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
)
```

### Example 9: Download - Asset Image Trailing

<img src="https://raw.githubusercontent.com/rudoapps/hybrid-hub-vault/main/flutter/images/hybrid-list-tile/9.png" width="400" alt="Example 9">

```dart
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
)
```

### Example 10: Album - Icon Trailing Config

<img src="https://raw.githubusercontent.com/rudoapps/hybrid-hub-vault/main/flutter/images/hybrid-list-tile/10.png" width="400" alt="Example 10">

```dart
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
)
```

### Example 11: Email - Minimal Design

<img src="https://raw.githubusercontent.com/rudoapps/hybrid-hub-vault/main/flutter/images/hybrid-list-tile/11.png" width="400" alt="Example 11">

```dart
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
)
```

### Example 12: Task - Compact Design

<img src="https://raw.githubusercontent.com/rudoapps/hybrid-hub-vault/main/flutter/images/hybrid-list-tile/12.png" width="400" alt="Example 12">

```dart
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
)
```

## Migration from v1.x to v2.0

Version 2.0.0 is a complete rewrite. Here's how to migrate:

### Key Changes

1. **Parameters → Config Objects**: All 100+ parameters are now grouped into 5 config objects
2. **Import Changes**: Multiple imports required for config classes
3. **Padding**: Four individual padding properties → single `EdgeInsets`
4. **Leading Type**: `isLeadingIcon` flag → typed sub-configurations
5. **Widget Type**: `StatefulWidget` → `StatelessWidget`

### Migration Example

**Before (v1.0.5):**
```dart
import 'package:hybrid_list_tile/hybrid_list_tile.dart';

HybridListTile(
  paddingTileTop: 20,
  paddingTileBottom: 20,
  paddingTileLeft: 16,
  paddingTileRight: 16,
  tileBackgroundColor: Colors.blue,
  borderTileColor: Colors.black,
  leadingText: 'AA',
  leadingTextColor: Colors.white,
  isOutlined: true,
  outlinedColor: Colors.white,
  title: 'Main title',
  titleColor: Colors.white,
  subtitle: 'Subtitle',
  subtitleColor: Colors.white,
  trailingIcon: Icons.arrow_forward_ios,
  trailingIconSize: 30,
  trailingIconColor: Colors.white,
)
```

**After (v2.0.0):**
```dart
import 'package:hybrid_list_tile/hybrid_list_tile.dart';
import 'package:hybrid_list_tile/config/tile/tile_config.dart';
import 'package:hybrid_list_tile/config/leading/leading_config.dart';
import 'package:hybrid_list_tile/config/leading/text/text_leading_config.dart';
import 'package:hybrid_list_tile/config/content/content_config.dart';
import 'package:hybrid_list_tile/config/content/title/title_config.dart';
import 'package:hybrid_list_tile/config/content/subtitle/subtitle_config.dart';
import 'package:hybrid_list_tile/config/trailing/trailing_config.dart';

HybridListTile(
  tileConfig: TileConfig(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
    backgroundColor: Colors.blue,
    borderColor: Colors.black,
  ),
  leadingConfig: LeadingConfig(
    text: TextLeadingConfig(
      text: 'AA',
      color: Colors.white,
      isOutlined: true,
      outlinedColor: Colors.white,
    ),
  ),
  contentConfig: ContentConfig(
    title: TitleConfig(
      text: 'Main title',
      color: Colors.white,
    ),
    subtitle: SubtitleConfig(
      text: 'Subtitle',
      color: Colors.white,
    ),
  ),
  trailingConfig: TrailingConfig(
    trailingIcon: Icons.arrow_forward_ios,
    trailingIconSize: 30,
    trailingIconColor: Colors.white,
  ),
)
```

### Property Mapping Reference

| v1.0.5 | v2.0.0 |
|--------|--------|
| `paddingTileTop/Bottom/Left/Right` | `TileConfig.padding: EdgeInsets` |
| `tileBackgroundColor` | `TileConfig.backgroundColor` |
| `splashTileColor` | `TileConfig.splashColor` |
| `borderTileColor` | `TileConfig.borderColor` |
| `borderTileRadius` | `TileConfig.borderRadius` |
| `leadingText` | `LeadingConfig.text.text` |
| `leadingTextColor` | `LeadingConfig.text.color` |
| `isLeadingTwoLined` | `LeadingConfig.text.isTwoLined` |
| `leadingTextLineTwo` | `LeadingConfig.text.secondLineText` |
| `isLeadingIcon` + `leadingIcon` | `LeadingConfig.icon.icon` |
| `leadingIconColor` | `LeadingConfig.icon.color` |
| `imagefromNetwork` | `LeadingConfig.networkImage.url` |
| `imageLeadingFromAsset` | `LeadingConfig.assetImage.assetPath` |
| `title` | `ContentConfig.title.text` |
| `titleColor` | `ContentConfig.title.color` |
| `titleBold` | `ContentConfig.title.bold` |
| `subtitle` | `ContentConfig.subtitle.text` |
| `subtitleColor` | `ContentConfig.subtitle.color` |
| `overTitleLeft` | `ContentConfig.overTitle.left` |
| `underSubtitleLeft` | `ContentConfig.underSubtitle.left` |

For a complete list of property mappings, see the [CHANGELOG](CHANGELOG.md).

## Author ✒️

* **Pablo Suárez Pantaleón** - *Flutter Developer* - [psuarez@laberit.es](mailto:psuarez@laberrit.es)

---

With ❤️ by RudoApps Flutter Team 😊

![Rudo Apps](https://rudo.es/wp-content/uploads/logo-rudo.svg)
