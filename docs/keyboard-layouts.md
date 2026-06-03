# Keyboard layouts on COSMIC (Caps+1/2/3)

## Problem

Pop 22 / GNOME allowed layout switching with Caps+number via XKB options and showed a center-screen OSD on Super+Space. On Pop 24 / COSMIC:

- There is no Caps+number XKB option for three layouts.
- Super+Space calls `InputSourceSwitch` via D-Bus but **no built-in OSD**.
- Editing `xkb_config` with `grp:win_space_toggle` bypasses COSMIC and breaks panel applet sync.

## Approach

1. **[keyd](https://github.com/rvaiya/keyd)** — kernel-level remapper; Caps becomes a layer, `1`/`2`/`3` run commands.
2. **`cosmic-set-layout`** — reorders layouts in COSMIC's `xkb_config` so the active layout is always **first** in the comma-separated list (how COSMIC's switcher works internally).

### Layout order mapping

| Key | Language | `xkb_config` layout string |
|-----|----------|----------------------------|
| Caps+1 | English | `us,ru,il` |
| Caps+2 | Russian | `ru,us,il` |
| Caps+3 | Hebrew | `il,us,ru` |

Change codes in `scripts/cosmic-set-layout` for your languages.

## COSMIC config file

```
~/.config/cosmic/com.system76.CosmicComp/v1/xkb_config
```

Ensure all three layouts are listed, for example:

```ron
layout: "us,ru,il",
variant: ",,",
options: None,
```

Add input sources in **COSMIC Settings → Input devices → Keyboard → Input sources** to match.

## keyd configuration

Config: `config/keyd/default.conf`

keyd is a system-wide daemon, so one `/etc/keyd/default.conf` serves every user
on the machine. The config calls the `keyd-layout-switch` wrapper, which resolves
the **currently active seat0 session user** at runtime and runs `cosmic-set-layout`
as them (with the right `XDG_RUNTIME_DIR` / `WAYLAND_DISPLAY` / D-Bus env). This
means Caps+1/2/3 works in whichever profile is logged in — handy on machines with
more than one user profile, where a hardcoded `runuser -u <name>` would only ever
switch one profile's layout.

Install keyd (builds from source, no cargo — keyd is C):

```bash
sudo ./scripts/install-keyd-layout-switch.sh
sudo systemctl status keyd
sudo keyd reload   # after config changes
```

## Super+Space

Still cycles layouts via COSMIC's native `InputSourceSwitch`. For OSD, see [layout-osd.md](layout-osd.md).

## References

- [cosmic-settings#963](https://github.com/pop-os/cosmic-settings/issues/963) — Super+Space / input sources
- [cosmic-settings-daemon input.rs](https://github.com/pop-os/cosmic-settings-daemon/blob/master/src/input.rs) — how `InputSourceSwitch` rotates layout order
