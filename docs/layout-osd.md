# Layout on-screen display (OSD)

COSMIC has volume/brightness OSD via `cosmic-osd` but **no keyboard layout overlay** like GNOME Shell.

## Solution

A small **GTK3 + GtkLayerShell** overlay:

- Compact badge centered on screen
- Full-screen transparent layer (not a full-screen dark panel)
- **Click-through** — empty input shape, keyboard interactivity off
- **300 ms** display time
- No focus steal

Fallback: `notify-send` (corner toast, 300 ms) if layer-shell libs are missing.

## Dependencies

Pop 24.04 packages (~310 KB installed):

```bash
sudo apt install libgtk-layer-shell0 gir1.2-gtklayershell-0.1
```

Also required (usually already present): `python3-gi`, GTK 3.

```bash
sudo ./scripts/finish-layout-osd-deps.sh
```

**Note:** Ubuntu/Pop ship **GtkLayerShell** (GTK3), not Gtk4LayerShell. The script uses GTK3 API.

## Scripts

| Script | Role |
|--------|------|
| `layout-osd.py` | Draws overlay |
| `layout-osd.sh` | Wrapper; tries Python, falls back to notify-send |
| `switch-layout-with-osd.sh` | Calls D-Bus `InputSourceSwitch`, then OSD |

## COSMIC shortcut override

Default Super+Space is `System(InputSourceSwitch)` with no visual feedback. Override in custom shortcuts:

```ron
(
    modifiers: [Super],
    key: "space",
): Spawn("/home/YOUR_USER/.local/bin/switch-layout-with-osd.sh"),
```

`cosmic-set-layout` also invokes `layout-osd.sh` for Caps+1/2/3.

## Customization

- **Duration:** `DISPLAY_MS` in `layout-osd.py`
- **Appearance:** `config/layout-osd/style.css`
- **Labels:** `LABELS` dict in `layout-osd.py` and `layout-osd.sh`

## What we avoided

- **zenity** — modal dialog, steals focus and cursor
- **wlosd via pip** — heavy build deps on Pop 24
- **IBus popup** — conflicts with COSMIC's Super+Space binding
