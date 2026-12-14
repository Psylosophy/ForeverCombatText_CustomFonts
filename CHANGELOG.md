# Changelog
## 0.2.4

### Added
  - CurseForge release workflow configuration
### Fixed
  - The text of the "Remove" button for each font now fits better to the button.

## 0.2.3

### Added
- Added a help section to the add-on's settings page, below the **Open Font Manager** button. It explains the changes required in Forever Combat Text's `Core.lua` (the patch, or the three manual edits) and how to add custom fonts.

## 0.2.2

### Added
- Added 40 new fonts to the preset list along with their respective font resources:
  - Almendra Bold
  - Almendra Regular
  - Audiowide
  - BADABBOOM
  - Black Mustang
  - Bubblegun
  - Chakra Petch Bold
  - Chopsic
  - Cinzel Bold
  - Cloister Black
  - Elegant
  - Fighting Spirit
  - Fighting Spirit Bold
  - Germania One
  - Good Brush
  - Grenze Gotisch
  - Harry Potter
  - Help Me
  - High Jersey
  - Lumos
  - Medieval Sharp Bold
  - MetalMania
  - Moonstar
  - New Rocker
  - Old London
  - One Piece
  - Oups
  - Oups Clean
  - Oups Outline
  - Pirata One
  - Readway
  - Revamped
  - Sanguine Frost
  - Sectar
  - Sectar Black
  - Speed Rush
  - Super Squad
  - The Oriental Silence
  - Uncial Antiqua
  - Unifraktur Maguntia
- Added `Patch_ForeverCombatText.bat`, a patch for the ForeverCombatText add-on. Run it from the `ForeverCombatText_CustomFonts` folder; it edits `Core.lua` in the `ForeverCombatText` folder:
  - Makes the add-on available as the global `ForeverCombatText` (inserts `_G.ForeverCombatText = addon` below line 2).
  - Makes ForeverCombatText's font table accessible as `addon.fontPaths` instead of a local `fontPaths`, and updates the font lookup in `GetFontPath` to use it.
  - Finds the lines to change by their text, so it does not depend on line numbers.
  - Creates a backup (`Core.lua.bak`) before changing anything, and leaves `Core.lua` untouched if the file is missing, a line cannot be found (or is found more than once), or the file cannot be written.
  - Reports a file that is already patched and does nothing; a partly patched file is reported as an error.
  - Re-run the patch after updating ForeverCombatText, since an update replaces `Core.lua`.

## 0.2.1

### Fixed
- Fixed UI layout and text wrapping issues in the Custom Font Manager:
  - Extended the font list view width to properly align with the internal window layout and accommodate scrollbar padding without clipping.
  - Replaced fixed row positioning clipping with flexible row scrolling and automatic `ScrollToEntry` tracking so newly added or renamed fonts immediately scroll into view.
  - Constrained status and label text elements to prevent long lines from overflowing or pushing lower UI components out of place.

## 0.2.0

### Added
- Added 2 new fonts to the preset list along with their respective font resources:
  - Anton
  - Bebas Neue

### Fixed
- New fonts added to the preset list in an update now appear in your custom fonts list automatically. Previously, the list was filled from the presets only once, so new presets only showed up after pressing **Reset**.

### Changed
- The add-on now remembers which presets it has already offered you. Fonts you remove stay removed, fonts you register yourself are never touched, and only presets you have not been offered before are added.
- **Reset** now also marks all current presets as offered.
- A chat message tells you how many new preset fonts were added after an update.
- The font list is now sorted alphabetically (case-insensitive). New presets, fonts you register and renamed fonts are placed in their alphabetical position, and your existing list is sorted once on login.
- Upgrading from an older version keeps your current list. Only presets you have never been offered are added, and presets you previously removed do not come back.

## 0.1.2

### Added
- Added 7 new fonts to the preset list along with their respective font resources:
  - Expressway
  - Homespun
  - LifeCraft
  - PF Tempesta Seven
  - Prototype
  - Roboto Bold
  - Visitor

### Fixed
- Updated the PEPSI font file to include an actual exclamation point (`!`) glyph.

## 0.1.1

### Fixed
- Live preview now renders the selected font. Custom fonts are loaded through Font objects (`CreateFont`) and applied with `SetFontObject()`, because `FontString:SetFont()` silently failed for custom add-on fonts on this client.
- The `[OK]` / `[FAIL]` indicators now reflect whether the client can actually load each font. Previously, every font was reported as loaded.
- A font that fails to load no longer breaks the preview. The window falls back to the default font and shows the reason in the status line.

### Changed
- Each font gets its own preview text, created once and then shown or hidden. The preview no longer re-applies a font to the same text each time you click a font.
- The font test is no longer repeated for every row on every list refresh.
- Error messages now include the specific reason a font failed and remind you to fully restart the game after adding new `.ttf` files (`/reload` is not enough).
- Debug Mode now logs the failure reason for each font that cannot be loaded.
- Internal code cleanup.

### Added
- `README.md` with installation, usage and troubleshooting instructions.

## 0.1.0
- Initial version release
- Added 6 custom fonts
- Added font manager UI
- Added live preview
- Added settings integration
