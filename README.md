# Forever Combat Text - Custom Fonts

![Forever Combat Text - Custom Fonts](logo.png)

> **Important:** For now, the `Core.lua` file of the **Forever Combat Text** add-on must be modified for this add-on to work. Either run the patch (`Patch_ForeverCombatText.bat`, a separate download) or make the three changes by hand. See [Patching Forever Combat Text](#patching-forever-combat-text).

A companion add-on that extends [Forever Combat Text](#requirements) addon by **Morpster** for **World of Warcraft: Classic Forever** by adding a custom font manager. It adds fifty-seven (57) new fonts to select for damage and allows you to add your own fonts. Drop `.ttf` files into a folder, register them in an in-game window (font manager), preview them live, and apply them to your combat text.

Instead of being limited to the default Forever Combat Text font selection, this addon allows you to use additional fonts for combat text readability and style and add your own custom fonts.

## Features

- **Custom fonts in the FCT dropdown.** Registered fonts are injected into Forever Combat Text's font list.
- **Live preview.** Click a font to see sample combat numbers (`14,820`, `42,950!`, `+8,410`) rendered in it before you apply it.
- **Load check.** Each font shows `[OK]` or `[FAIL]` based on whether the client can actually load the file.
- **Custom Font Manager.** Register, rename, remove and reset fonts without editing any files.
- **Alphabetical list.** The font list is always sorted alphabetically. New presets, fonts you register and renamed fonts are placed in their correct position.
- **New presets arrive automatically.** When an update adds preset fonts, they appear in your list at login with no Reset needed. Fonts you removed stay removed, and fonts you registered yourself are never touched.
- **Fifty-seven (57) new preset fonts included.**
  - Alfa Slab One
  - Almendra Bold
  - Almendra Regular
  - Anton
  - Audiowide
  - BADABBOOM
  - Bangers
  - Bebas Neue
  - Big Noodle Titling
  - Big Noodle Titling Oblique
  - Black Mustang
  - Bubblegun
  - Chakra Petch Bold
  - Chopsic
  - Cinzel Bold
  - Cloister Black
  - DIE DIE DIE
  - Elegant
  - Expressway
  - Fighting Spirit
  - Fighting Spirit Bold
  - Germania One
  - Good Brush
  - Grenze Gotisch
  - Harry Potter
  - Help Me
  - High Jersey
  - Homespun
  - LifeCraft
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
  - PEPSI (fixed version)
  - PF Tempesta Seven
  - Pirata One
  - Prototype
  - Readway
  - Revamped
  - Righteous
  - Roboto Bold
  - Sanguine Frost
  - Sectar
  - Sectar Black
  - Speed Rush
  - Super Squad
  - The Oriental Silence
  - Uncial Antiqua
  - Unifraktur Maguntia
  - Visitor
  - Zero Cool
- **In-game help.** The add-on's settings page has a help section explaining the required `Core.lua` changes and how to add custom fonts.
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
   ├── Patch_ForeverCombatText.bat      (separate download, not included)
   └── Fonts\
       ├── AlfaSlabOne-Regular.ttf
       ├── Almendra-Bold.ttf
       ├── Almendra-Regular.ttf
       ├── Anton.ttf
       ├── Audiowide-Regular.ttf
       ├── BADABBOOM.ttf
       ├── Bangers-Regular.ttf
       ├── BebasNeue-Regular.ttf
       ├── big_noodle_titling.ttf
       ├── big_noodle_titling_oblique.ttf
       ├── BlackMustang.ttf
       ├── bubblegun.ttf
       ├── ChakraPetch-Bold.ttf
       ├── Chopsic.ttf
       ├── Cinzel-Bold.ttf
       ├── CloisterBlack.ttf
       ├── diediedie.ttf
       ├── ELEGANT.ttf
       ├── expressway.ttf
       ├── FightingSpirit2.otf
       ├── FightingSpirit2bold.otf
       ├── GermaniaOne-Regular.ttf
       ├── GoodBrush.ttf
       ├── GrenzeGotisch-VariableFont_wght.ttf
       ├── HarryPotter.ttf
       ├── HelpMe.ttf
       ├── HighJersey.ttf
       ├── homespun.ttf
       ├── LifeCraft_Font.ttf
       ├── Lumos.ttf
       ├── MedievalSharp-Bold.ttf
       ├── MetalMania-Regular.ttf
       ├── Moonstar.ttf
       ├── NewRocker-Regular.ttf
       ├── OldLondon.ttf
       ├── onepiecefont.ttf
       ├── Oups.ttf
       ├── Oups_Clean.ttf
       ├── Oups_Outline.ttf
       ├── PEPSI_pl.ttf
       ├── pf_tempesta_seven.ttf
       ├── PirataOne-Regular.ttf
       ├── Prototype.ttf
       ├── readway-regular.ttf
       ├── Revamped.ttf
       ├── Righteous-Regular.ttf
       ├── Roboto-Bold.ttf
       ├── SanguineFrost.ttf
       ├── Sectar.ttf
       ├── Sectar_SP_Back.ttf
       ├── Speed-Rush-Regular.ttf
       ├── SuperSquad.ttf
       ├── TheOrientalSilence.ttf
       ├── UncialAntiqua-Regular.ttf
       ├── UnifrakturMaguntia-Regular.ttf
       ├── visitor1.ttf
       └── ZeroCool.ttf
   ```

   Two of the bundled fonts, Fighting Spirit and Fighting Spirit Bold, are OpenType (`.otf`) files. All others are `.ttf`.

3. Download and run the patch (`Patch_ForeverCombatText.bat`) for Forever Combat Text or manually edit the `Core.lua` file of Forever Combat text. See [Patching Forever Combat Text](#patching-forever-combat-text).

4. Start the game.

> **Important:** WoW only indexes font files when the client starts. Any `.ttf` you add or change needs a **full game restart**. `/reload` and the in-game *Reload UI* button are not enough.

## Patching Forever Combat Text

You can perform the 3 changes described below manually or by downloading and running a `.bat` file that performs those manually.
These changes must be done in order to allow the addition of the custom fonts.
For the download link of the `.bat` file check the Addon's description in Curseforge.

`Patch_ForeverCombatText.bat` is a **separate download** and is not included in this add-on's folder. It is a Windows batch file that edits `Core.lua` in the `ForeverCombatText` add-on folder. 
Save it in the `ForeverCombatText_CustomFonts` folder and run it from there, for example by double-clicking it, before you start the game. Both add-on folders must sit side by side in `Interface\AddOns\`.

It makes three changes:

| Change | Result |
|---|---|
| Inserts a new line below line 2 | `_G.ForeverCombatText = addon` |
| Changes `local fontPaths = {` | `addon.fontPaths = {` |
| Changes `return fontPaths[self.db.fontFace] or STANDARD_TEXT_FONT` | `return addon.fontPaths[self.db.fontFace] or STANDARD_TEXT_FONT` |

How it behaves:

- The two changed lines are found by their text, not by line number.
- Before changing anything it saves a backup next to `Core.lua` as `Core.lua.bak`. If a `.bak` already exists, the new backup gets a timestamp in its name instead.
- It changes nothing, and shows an error, if the `ForeverCombatText` folder or `Core.lua` is missing, if a line to change cannot be found or is found more than once, if `Core.lua` is not valid UTF-8, or if the file cannot be written.
- If `Core.lua` is already patched, it says so and does nothing. A partly patched file is reported as an error.
- It warns if the file still uses the bare name `fontPaths` anywhere else.
- To undo the patch, replace `Core.lua` with `Core.lua.bak`.
- Updating Forever Combat Text replaces `Core.lua`, so run the patch again after an update.

## Usage

### Opening the Font Manager

Any of these opens the window:

- Type `/fctfonts` (it toggles the window)
- Click the **Custom Fonts** button in the Forever Combat Text options panel
- Open **Game Menu → Options → AddOns → Forever Combat Text - Custom Fonts** and click **Open Font Manager**. The same page has a help section below the button with the required `Core.lua` changes and the steps for adding fonts.

### Previewing and applying a font

1. Click a font in the list. The preview box shows your sample numbers in that font.
2. Click **Apply** to make it the active font for Forever Combat Text. The active font is marked `(Active)` in green.

### The font list

- The list is sorted alphabetically by display name.
- When an add-on update ships new preset fonts, they are added to your list automatically the next time you log in. A chat message tells you how many were added.
- Removing a font is permanent: a preset you removed is not added back by updates. To bring back every default preset, use **Reset**.
- Fonts you register yourself are never changed or removed by updates.

### Adding your own font

1. Copy the `.ttf` file into the `Fonts` folder.
2. **Fully restart the game.**
3. Open the Font Manager and enter:
   - **Display Name:** the name shown in the list and in FCT's dropdown
   - **Font Filename:** the file name, e.g. `MyFont.ttf`. A bare filename is looked up in the add-on's `Fonts\` folder. A full path (with `\` or `/`) is also accepted.
4. Click **Register**. If the client can load the font, it is added to the list in its alphabetical position and selected for preview.

### Buttons

| Button | What it does |
|---|---|
| **Register** | Adds a new font from the Display Name and Font Filename fields |
| **Rename** | Renames the selected font to the text in the Display Name field. The font moves to its new alphabetical position |
| **Apply** | Sets the selected font as the active Forever Combat Text font |
| **Reset** | Replaces your list with all default presets, removing fonts you registered yourself (asks for confirmation) |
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

**The patch reports an error**
Nothing was changed. Read the message in the window: the usual causes are that the `ForeverCombatText` folder is not next to `ForeverCombatText_CustomFonts`, that the lines to change were not found because your Forever Combat Text version differs, or that `Core.lua` is read-only. If the game is running, close it and try again.

**A new preset font is missing from my list**
Presets are added at login after an update. Make sure the updated add-on is installed, then log in again. If you previously removed that preset, it will not return on its own. Use **Reset**, or register it again manually.

**The preview doesn't change**
Turn on **Debug Mode**, click **Logs**, and select the font again. The log records the exact path and the reason it failed.

**The font previews fine but combat text looks unchanged**
Make sure you clicked **Apply**, then trigger some combat text. The add-on supplies the font path to Forever Combat Text through its font list. If FCT renders its text in a way that ignores that path, the in-game result can differ from the preview.

**Letters or numbers appear blank or as boxes**
Some decorative fonts lack certain glyphs. The font loads but cannot draw those characters. Try another font.

## How it works

- Registered fonts are saved in the `ForeverCombatTextCustomFontsDB` saved variable, along with a record of which preset fonts you have already been offered. At login, only presets not yet offered are added, which is how new presets appear without overriding your removals.
- The list is sorted alphabetically (case-insensitive) at login and whenever a font is registered or renamed.
- Each font is added to Forever Combat Text's `fontOptions` list, and `GetFontPath` is hooked so FCT receives the custom file path whenever one of your fonts is selected.
- The included patch makes Forever Combat Text available as the global `ForeverCombatText` and makes its font table accessible as `addon.fontPaths`.
- On this client, `FontString:SetFont()` silently fails for custom add-on fonts, while a Font object created with `CreateFont()` accepts the same file. The add-on therefore loads every font into a Font object, uses it to verify that the file loads, and applies it to the preview with `SetFontObject()`.

## Fonts and licensing

This add-on does not grant any license to the fonts you use with it. Check the license of each font before you share or redistribute it. Some bundled fonts ship with their own license files in the `Fonts` folder.

## Credits

Built as a companion add-on for **Forever Combat Text** by **Morpster**.
