# Changelog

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
