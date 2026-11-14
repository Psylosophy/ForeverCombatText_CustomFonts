# Forever Combat Text - Custom Fonts

![Forever Combat Text - Custom Fonts](logo.png)

A companion addon for **Forever Combat Text** that adds additional combat text fonts and an in-game font management interface.

Instead of being limited to the default Forever Combat Text font selections, this addon allows players to use additional display fonts specifically designed for combat text readability and style.

---

## Features

### Additional Font Pack

Adds the following font presets:

- Alfa Slab One
- Big Noodle Titling
- Big Noodle Titling Oblique
- PEPSI
- Righteous
- Zero Cool

All fonts are automatically integrated into the Forever Combat Text font dropdown.

---

### Custom Font Manager

Includes a complete in-game font management interface.

Features include:

- Live font preview
- Apply fonts directly from the UI
- Register additional custom fonts
- Rename custom fonts
- Remove custom fonts 
- Built-in font validation
- Debug logging system
- One-click UI reload button

---

### Forever Combat Text Integration

This addon integrates directly with Forever Combat Text.

Features:

- Automatic detection of Forever Combat Text
- Seamless font dropdown injection
- Custom font path handling
- No manual configuration required

---

## Requirements

### Required Addon

**Forever Combat Text**

This addon will not function without Forever Combat Text installed and enabled.

---

## Installation

### Step 1

Extract the addon folder into:

```text
World of Warcraft
└─ _forever_
   └─ Interface
      └─ AddOns
          └─ ForeverCombatText_CustomFonts
```

### Step 2

Ensure the folder contains:

```text
ForeverCombatText_CustomFonts
├─ ForeverCombatText_CustomFonts.toc
├─ ForeverCombatText_CustomFonts.lua
└─ Fonts
    ├─ AlfaSlabOne-Regular.ttf
    ├─ big_noodle_titling.ttf
    ├─ big_noodle_titling_oblique.ttf
    ├─ PEPSI_pl.ttf
    ├─ Righteous-Regular.ttf
    └─ ZeroCool.ttf
```

### Step 3

Restart the game or execute:

```text
/reload
```

---

## Usage

### Open the Font Manager

Use:

```text
/fctfonts
```

The Font Manager window will appear.

---

### Enable Debug Mode

Use:

```text
/fctfonts debug
```

Debug mode can also be enabled from inside the Font Manager window.

---

### Add a Custom Font

1. Copy a `.ttf` font file into:

```text
Interface\AddOns\ForeverCombatText_CustomFonts\Fonts\
```

2. Reload the UI:

```text
/reload
```

3. Open:

```text
/fctfonts
```

4. Enter:

- Display Name
- Font Filename

Example:

```text
Display Name:
Anton

Font Filename:
Anton-Regular.ttf
```

5. Click **Register**.

---

### Apply a Font

1. Select a font from the list.
2. Review the preview.
3. Click **Apply**.

The selected font becomes the active Forever Combat Text font immediately.

---

## Slash Commands

| Command | Description |
|----------|-------------|
| `/fctfonts` | Open Font Manager |
| `/fctfonts debug` | Toggle Debug Mode |

---

## Troubleshooting

### Font Does Not Appear

Verify:

- The font file is a valid `.ttf