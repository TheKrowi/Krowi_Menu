# Changelog
All notable changes to this project will be documented in this file.

## 2.3 - 2026-12-24
### Fixed
- Menu (Classic): `UIDropDownMenu_Refresh` no longer writes the `numButtons` field onto Blizzard's `DropDownList` frames itself

### Changed
- Library version 1 → 2, so this copy replaces an older embedded one
- Updated supported interfaces: `120105 → 120107` (Midnight 12.1.7)

## 2.2 - 2026-10-22
### Added
- MenuBuilder: `New(config)` takes `modern = true` to build that menu with Blizzard's menu system on any client, not only Retail; set it up with `SetupMenuForModern` or open it with `ShowPopup`, as on Retail. WoW Forever runs Retail's interface and has Blizzard's menus. Without the field every builder works as before

### Fixed
- MenuBuilder: `New()` without a config no longer errors

### Changed
- MenuBuilder: library version 1 → 2, so this copy replaces an older embedded one
- Updated supported interfaces: `120000, 110207 → 120105` (Midnight 12.1.5), `50503 → 50504` (Mists Classic), `20505 → 20506` (Burning Crusade Anniversary), added `16001` (WoW Forever), `11508 → 11509` (Classic Era)

## 2.1 - 2026-01-24
### Removed
- MenuBuilder: Deprecated build version helpers (`CreateBuildVersionFilter`, major/minor group builders, Select/Deselect All versions) were dropped; consumers should construct version menus externally

## 2.0 - 2026-01-14
### Changed
- Migrated from LibStub to Krowi_LibMan library management system
- Renamed all library files, removing "-1.0" suffix:
  - Krowi_Menu-1.0.lua → Krowi_Menu.lua
  - Krowi_MenuBuilder-1.0.lua → Krowi_MenuBuilder.lua
  - Krowi_MenuItem-1.0.lua → Krowi_MenuItem.lua
  - Krowi_MenuUtil-1.0.lua → Krowi_MenuUtil.lua
  - Krowi_Menu-1.0.xml → Krowi_Menu.xml
- Updated library initialization to use KROWI_LIBMAN:NewLibrary with new naming convention ('Krowi_Menu_2', 'Krowi_MenuBuilder_2', etc.)
- Simplified copyright headers across all files
- Updated MenuBuilder to use Krowi_Util_2 library
- Code style: Converted double quotes to single quotes throughout codebase

## 1.0.12 - 2026-01-10
### TBC Classic
- Support added

## 1.0.11 - 2026-01-09
### Added
- Support for WoW 12.0.0 (Midnight)
- Menu (Classic): Automatic submenu repositioning to prevent menus from appearing off-screen vertically

## 1.0.10 - 2026-01-07
### Added
- MenuBuilder: CreateButton method for creating simple buttons (both Modern and Classic implementations)

### Changed
- MenuBuilder: All Create* methods now consistently return the created element for further manipulation

## 1.0.9 - 2026-01-04
### Added
- MenuBuilder: SetElementEnabled method for dynamically enabling/disabling menu elements (buttons, checkboxes, radio buttons) after creation

### Changed
- MenuBuilder: Renamed internal table from `MenuBuilder` to `menuBuilder` (lowercase) for consistency
- MenuBuilder: Simplified menu tag generation - removed verbose prefixes, now uses uniqueTag directly
- MenuItem: Changed KROWI_MENU_LIBRARY_MINOR initialization to direct assignment for consistency

## 1.0.8 - 2025-12-29
### Added
- MenuBuilder: CreateSubmenuRadio method for creating radio buttons in submenus with custom callbacks
- MenuBuilder: Generic CreateSelectDeselectAll method for flexible batch operations on any filter type
- MenuBuilder: Generic CreateSelectDeselectAllButtons method for creating Select All/Deselect All button pairs
- MenuBuilder: Generic OnAllSelect callback for handling batch select/deselect operations

### Changed
- MenuBuilder: Removed verbose inline documentation, moved detailed API docs to Description.md
- MenuBuilder: Simplified section separators and removed redundant comments
- MenuBuilder: Standardized code formatting (consistent indentation, removed inconsistent semicolons)

### Removed
- MenuBuilder: SetRewardsFilters callback (replaced by generic OnAllSelect)
- MenuBuilder: SetFactionFilters callback (replaced by generic OnAllSelect)
- MenuBuilder: CreateSelectDeselectAllRewards method (replaced by generic CreateSelectDeselectAll)
- MenuBuilder: CreateSelectDeselectAllFactions method (replaced by generic CreateSelectDeselectAll)

## 1.0.7 - 2025-12-29
### Changed
- MenuBuilder: Fixed KeyEqualsText callback parameter order to match documentation (filters, keys, value)
- MenuBuilder: Updated CreateRadio methods to support custom value parameter separate from display text

### Added
- MenuBuilder: CreateCustomCheckbox method for custom checkbox implementations
- MenuBuilder: CreateCustomRadio method for custom radio button implementations

## 1.0.6 - 2025-12-28
### Added
- MenuBuilder: BindCallbacks utility function to eliminate callback boilerplate
- MenuBuilder: Default implementations for KeyIsTrue and KeyEqualsText using Krowi_Util
- Version constants (MAJOR, MINOR) exposed on all library objects
- Shared KROWI_MENU_LIBRARY_MINOR constant for consistent versioning across all files

## 1.0.5 - 2025-12-08
### Fixed
- Krowi_PopupDialog reference

## 1.0.4 - 2025-12-07
### Changed
- Codebase for upload