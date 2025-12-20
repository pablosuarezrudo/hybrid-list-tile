import 'over_title/over_title_config.dart';
import 'title/title_config.dart';
import 'subtitle/subtitle_config.dart';
import 'under_subtitle/under_subtitle_config.dart';

/// Configuration for the content section of a [HybridListTile].
///
/// The content section appears in the center of the tile and consists of up to four rows:
/// 1. Over-title (top row, often used for labels or timestamps)
/// 2. Title (main heading)
/// 3. Subtitle (secondary text)
/// 4. Under-subtitle (bottom row, often used for metadata)
///
/// All sections are optional.
///
/// Example:
/// ```dart
/// ContentConfig(
///   title: TitleConfig(
///     text: 'John Doe',
///     color: Colors.black,
///     bold: true,
///   ),
///   subtitle: SubtitleConfig(
///     text: 'Senior Developer',
///     color: Colors.grey,
///   ),
/// )
/// ```
class ContentConfig {
  /// Configuration for the over-title row (top of content).
  ///
  /// Typically used for labels, categories, or timestamps.
  final OverTitleConfig? overTitle;

  /// Configuration for the main title.
  ///
  /// This is the primary text of the tile.
  final TitleConfig? title;

  /// Configuration for the subtitle.
  ///
  /// Secondary descriptive text below the title.
  final SubtitleConfig? subtitle;

  /// Configuration for the under-subtitle row (bottom of content).
  ///
  /// Typically used for metadata or additional information.
  final UnderSubtitleConfig? underSubtitle;

  /// Creates a [ContentConfig].
  ///
  /// All parameters are optional.
  const ContentConfig({
    this.overTitle,
    this.title,
    this.subtitle,
    this.underSubtitle,
  });
}
