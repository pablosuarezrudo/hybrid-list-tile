## 2.0.0

**MAJOR BREAKING CHANGES - Complete API Redesign**

* Complete architectural redesign from flat parameter API (100+ parameters) to modular config-based API (5 config objects)
* Changed from `StatefulWidget` to `StatelessWidget`
* Migrated to hierarchical configuration system:
  - `TileConfig` - tile appearance and padding
  - `LeadingConfig` - with sub-configs for text, icon, network image, and asset image
  - `ContentConfig` - with sub-configs for overTitle, title, subtitle, and underSubtitle
  - `TrailingConfig` - with support for icons and asset images
* All import paths changed to modular structure under `config/` directory
* Numerous parameter renames for consistency (e.g., `tileBackgroundColor` → `backgroundColor`)
* Individual padding properties replaced with `EdgeInsets`
* Removed `isLeadingIcon` flag in favor of typed sub-configurations

**New Features:**
* Added `fontSize` properties to all text-based configurations
* Added `lineSpacing` control in TextLeadingConfig
* Added `contentPadding` property in TileConfig
* Added asset image support in trailing position
* Improved type safety and parameter validation

**Migration:** This version requires updating ALL existing implementations. See README.md for detailed migration guide and examples

## 1.0.5

* Change GitHub images urls

## 1.0.4

* Change GitHub repository images

## 1.0.3

* Updated GitHub images

## 1.0.2

* Added GitHub repository

## 1.0.1

* Initial release:
  - Added customizable ListTile widget.
  - Integrated Google Fonts for text styling.