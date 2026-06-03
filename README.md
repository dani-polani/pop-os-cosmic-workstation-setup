# Pop!_OS 24 COSMIC Workstation Setup

Documentation and scripts for making **Pop!_OS 24.04 LTS** with the **COSMIC** desktop usable when coming from **Pop 22 / GNOME**.

COSMIC is a new Wayland desktop (not GNOME). GNOME extensions, hot corners, layout OSD, and some settings from Pop 22 do **not** carry over. This repo documents practical workarounds that work on COSMIC without patching the compositor.

## What this setup provides

| Feature | Solution | Docs |
|--------|----------|------|
| Hot corner (top-left → workspace overview) | [waycorner](https://github.com/AndreasBackx/waycorner) binary + systemd user service | [docs/hot-corners.md](docs/hot-corners.md) |
| Direct layout switch (Caps+1/2/3) | [keyd](https://github.com/rvaiya/keyd) + `cosmic-set-layout` | [docs/keyboard-layouts.md](docs/keyboard-layouts.md) |
| Layout OSD on Super+Space and Caps+1/2/3 | Custom GTK3 layer-shell overlay (~300 ms, click-through) | [docs/layout-osd.md](docs/layout-osd.md) |
| COSMIC updates & limitations | apt / COSMIC Store; missing Settings page | [docs/cosmic-notes.md](docs/cosmic-notes.md) |

## Target environment

- **OS:** Pop!_OS 24.04 LTS
- **Desktop:** COSMIC (`XDG_CURRENT_DESKTOP=COSMIC`)
- **Example layouts:** English (`us`), Russian (`ru`), Hebrew (`il`)

Adjust layout codes and key bindings in the config files if you use different languages.

## Quick install

Clone the repo, review scripts, then run:

```bash
git clone https://github.com/dani-polani/pop-os-cosmic-workstation-setup.git
cd pop-os-cosmic-workstation-setup
./install.sh
```

The installer:

1. Installs **waycorner** (prebuilt binary, no Rust/cargo)
2. Deploys scripts to `~/.local/bin` and configs to `~/.config`
3. Enables the **waycorner** user systemd service
4. Prompts you to run two **sudo** steps for **keyd** and **layout-osd** dependencies

### Manual sudo steps (after `./install.sh`)

```bash
sudo ./scripts/install-keyd-layout-switch.sh
sudo ./scripts/finish-layout-osd-deps.sh
```

### COSMIC shortcut for Super+Space OSD

Add this binding to `~/.config/cosmic/com.system76.CosmicSettings.Shortcuts/v1/custom` (or merge from `config/cosmic/custom-shortcuts.snippet`):

```ron
(
    modifiers: [Super],
    key: "space",
): Spawn("/home/YOUR_USER/.local/bin/switch-layout-with-osd.sh"),
```

Replace `YOUR_USER` with your username. Log out/in if the shortcut does not apply immediately.

## File layout (after install)

```
~/.local/bin/
  waycorner
  cosmic-set-layout
  keyd-layout-switch              # copied to /usr/local/bin by install script
  switch-layout-with-osd.sh
  layout-osd.sh
  layout-osd.py
  install-keyd-layout-switch.sh
  finish-layout-osd-deps.sh

~/.config/waycorner/config.toml
~/.config/layout-osd/style.css
~/.local/share/keyd/default.conf   # copied to /etc/keyd by install script
~/.config/systemd/user/waycorner.service
```

## Default key bindings

| Input | Action |
|-------|--------|
| Mouse → top-left corner | Open workspace overview (`cosmic-workspaces`) |
| Caps + 1 | English (`us`) |
| Caps + 2 | Russian (`ru`) |
| Caps + 3 | Hebrew (`il`) |
| Super + Space | Cycle input source + center OSD |

Caps Lock normal behavior is disabled intentionally.

## Uninstall

```bash
systemctl --user disable --now waycorner.service
sudo systemctl disable --now keyd
rm -f ~/.local/bin/{waycorner,cosmic-set-layout,switch-layout-with-osd.sh,layout-osd.sh,layout-osd.py}
rm -rf ~/.config/waycorner ~/.config/layout-osd
sudo rm -f /etc/keyd/default.conf
```

Remove the `Super+space` `Spawn(...)` entry from COSMIC custom shortcuts if added.

## License

MIT — see [LICENSE](LICENSE).

## Contributing

Issues and PRs welcome. Tested on Pop!_OS 24.04 COSMIC; other distros running COSMIC may work with minor path tweaks.
