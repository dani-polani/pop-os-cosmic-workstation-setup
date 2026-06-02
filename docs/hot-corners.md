# Hot corners on COSMIC

COSMIC does **not** include GNOME-style hot corners. System76 developers recommend third-party tools:

- [waycorner](https://github.com/AndreasBackx/waycorner)
- [wlhc](https://git.sr.ht/~whynothugo/wlhc)

This setup uses **waycorner** with a prebuilt release binary (~4.6 MB). **No cargo/Rust toolchain required.**

## Configuration

`config/waycorner/config.toml`:

```toml
[main-monitor]
enter_command = ["cosmic-workspaces"]
locations = ["top_left"]
size = 10
margin = 20
timeout_ms = 0
```

- **top_left** + `cosmic-workspaces` mimics GNOME Activities / workspace overview.
- Add more corners or commands by extending `locations` and using separate monitor sections (see waycorner README).

## systemd user service

`systemd/waycorner.service` starts waycorner after `cosmic-session.target` and restarts on failure.

```bash
systemctl --user enable --now waycorner.service
journalctl --user -u waycorner.service -f   # debug
waycorner --preview                          # visualize hit areas
```

## References

- [COSMIC hot corner feature request](https://github.com/pop-os/cosmic-epoch/issues/667)
