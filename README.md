# Forever Combat Text - Custom Fonts

![Forever Combat Text - Custom Fonts](logo.png)

A companion add-on that extends [Forever Combat Text](#requirements) addon by **Morpster** for **World of Warcraft: Classic Forever** by adding a custom font manager. It adds fifteen (15) new fonts to select for damage and allows you to add your own fonts. Drop `.ttf` files into a folder, register them in an in-game window (font manager), preview them live, and apply them to your combat text.

Instead of being limited to the default Forever Combat Text font selection, this addon allows you to use additional fonts for combat text readability and style and add your own custom fonts.

## Features

- **Custom fonts in the FCT dropdown.** Registered fonts are injected into Forever Combat Text's font list.
- **Live preview.** Click a font to see sample combat numbers (`14,820`, `42,950!`, `+8,410`) rendered in it before you apply it.
- **Load check.** Each font shows `[OK]` or `[FAIL]` based on whether the client can actually load the file.
- **Custom Font Manager** Register, rename, remove and reset fonts without editing any files.
- **Fifteen (15) new preset fonts included.** 
  - Alfa Slab One
  - Bangers
  - Big Noodle Titling
  - Big Noodle Titling Oblique
  - DIE DIE DIE
  - Expressway
  - Homespun
  - LifeCraft
  - PEPSI (fixed version)
  - PF Tempesta Seven
  - Prototype
  - Righteous
  - Roboto Bold
  - Visitor
  - Zero Cool
- **Debug console.** An optional log window and chat output for troubleshooting.
- **One-click UI reload button**

## Requirements

- World of Warcraft: Classic Forever
- The **Forever Combat Text** add-on, installed and enabled

## Installation

1. Place the add-on folder in your AddOns directory. The folder name must be exactly `ForeverCombatText_CustomFonts`:

   ```
   World of Warcraft\_forever_\Interface\AddOns\ForeverCombatText_CustomFonts\
   ```

2. Make sure the font files are inside a `Fonts` subfolder:

   ```
   ForeverCombatText_CustomFonts\
   ├── ForeverCombatText_CustomFonts.toc
   ├── ForeverCombatText_CustomFonts.lua
   └── Fonts\
       ├── AlfaSlabOne-Regular.ttf
       ├── Bangers-Regular.ttf
       ├── big_noodle_titling.ttf
       ├── big_noodle_titling_oblique.ttf
       ├── diediedie.ttf
       ├── expressway.ttf
       ├── homespun.ttf
       ├── LifeCraft_Font.ttf
       ├── PEPSI_pl.ttf
       ├── pf_tempesta_seven.ttf
       ├── Prototype.ttf
       ├── Righteous-Regular.ttf
       ├── Roboto-Bold.ttf
       ├── visitor1.ttf
       └── ZeroCool.ttf
   ```

3. Start the game.

> **Important:** WoW only indexes font files when the client starts. Any `.ttf` you add or change needs a **full game restart**. `/reload` and the in-game *Reload UI* button are not enough.

## Usage

### Opening the Font Manager

Any of these opens the window:

- Type `/fctfonts` (it toggles the window)
- Click the **Custom Fonts** button in the Forever Combat Text options panel
- Open **Game Menu → Options → AddOns → Forever Combat Text - Custom Fonts** and click **Open Font Manager**

### Previewing and applying a font

1. Click a font in the list. The preview box shows your sample numbers in that font.
2. Click **Apply** to make it the active font for Forever Combat Text. The active font is marked `(Active)` in green.

### Adding your own font

1. Copy the `.ttf` file into the `Fonts` folder.
2. **Fully restart the game.**
3. Open the Font Manager and enter:
   - **Display Name:** the name shown in the list and in FCT's dropdown
   - **Font Filename:** the file name, e.g. `MyFont.ttf`. A bare filename is looked up in the add-on's `Fonts\` folder. A full path (with `\` or `/`) is also accepted.
4. Click **Register**. If the client can load the font, it is added to the list and selected for preview.

### Buttons

| Button | What it does |
|---|---|
| **Register** | Adds a new font from the Display Name and Font Filename fields |
| **Rename** | Renames the selected font to the text in the Display Name field |
| **Apply** | Sets the selected font as the active Forever Combat Text font |
| **Reset** | Restores the default presets (asks for confirmation) |
| **Reload UI** | Runs `/reload` |
| **Remove** | Removes that font from the list (per-row button) |

The active font cannot be renamed or removed. Switch to another font first.

### Slash commands

| Command | Description |
|---|---|
| `/fctfonts` | Open or close the Font Manager |
| `/fctfonts debug` | Toggle debug output in chat |

## Troubleshooting

**A font shows `[FAIL]`**
The client could not load the file. Check that:
- The filename matches exactly, including the extension. Turn on "File name extensions" in Windows Explorer to spot a doubled `.ttf.ttf`.
- The file is a valid TrueType font and sits in the `Fonts` folder.
- You fully restarted the game after adding the file.

**The preview doesn't change**
Turn on **Debug Mode**, click **Logs**, and select the font again. The log records the exact path and the reason it failed.

**The font previews fine but combat text looks unchanged**
Make sure you clicked **Apply**, then trigger some combat text. The add-on supplies the font path to Forever Combat Text through its font list. If FCT renders its text in a way that ignores that path, the in-game result can differ from the preview.

**Letters or numbers appear blank or as boxes**
Some decorative fonts lack certain glyphs. The font loads but cannot draw those characters. Try another font.

## How it works

- Registered fonts are saved in the `ForeverCombatTextCustomFontsDB` saved variable.
- Each font is added to Forever Combat Text's `fontOptions` list, and `GetFontPath` is hooked so FCT receives the custom file path whenever one of your fonts is selected.
- On this client, `FontString:SetFont()` silently fails for custom add-on fonts, while a Font object created with `CreateFont()` accepts the same file. The add-on therefore loads every font into a Font object, uses it to verify that the file loads, and applies it to the preview with `SetFontObject()`.

## Fonts and licensing

This add-on does not grant any license to the fonts you use with it. Check the license of each font before you share or redistribute it. Some bundled fonts ship with their own license files in the `Fonts` folder.

## Credits

Built as a companion add-on for **Forever Combat Text** by **Morpster**.
