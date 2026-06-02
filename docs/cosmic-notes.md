# COSMIC notes: updates, animations, expectations

## Updating Pop!_OS and COSMIC

COSMIC components are normal **apt** packages from `http://apt.pop-os.org/release` (`cosmic-comp`, `cosmic-settings`, `cosmic-panel`, applets, etc.).

### Where to update

| Method | Notes |
|--------|-------|
| **COSMIC Store → Updates** | GUI; left sidebar "Updates" |
| **`sudo apt update && sudo apt full-upgrade`** | Most reliable |
| **`pop-upgrade release upgrade`** | Major release upgrades (e.g. 22 → 24) |

### Not in COSMIC Settings (yet)

Pop 22 had **Settings → OS Upgrade & Recovery** (system updates, recovery partition, release upgrade). On Pop 24 this page is **not migrated** to COSMIC Settings:

- [cosmic-settings#148](https://github.com/pop-os/cosmic-settings/issues/148)
- [cosmic-settings#1696](https://github.com/pop-os/cosmic-settings/issues/1696)

Missing the page in Settings does **not** mean there are no updates — use Store or apt.

### Following development

- [System76 blog](https://system76.com/blog)
- [COSMIC Epoch 2/3 roadmap](https://system76.com/blog/post/cosmic-epoch-2-and-3-roadmap)
- GitHub: [cosmic-epoch](https://github.com/pop-os/cosmic-epoch), [cosmic-comp](https://github.com/pop-os/cosmic-comp)

## Workspace animations

Keyboard workspace switching (**Super+Ctrl+arrows**) uses compositor animations (~200 ms slide). **Super+1–9** can feel instant.

The **workspace overview** (`cosmic-workspaces`, hot corner, Super+W) has limited animation polish compared to GNOME — tracked for future work:

- [libcosmic#1116](https://github.com/pop-os/libcosmic/issues/1116) — desktop animation polish
- [cosmic-comp#376](https://github.com/pop-os/cosmic-comp/issues/376) — reduce/disable animations (open PR [#2209](https://github.com/pop-os/cosmic-comp/pull/2209))

There is **no hidden user setting** to enable overview animations. Workspace orientation (**Settings → Desktop → Workspaces → Horizontal/Vertical**) changes slide axis for keyboard switching only.

## Why not stay on Pop 22?

Pop 24 replaces GNOME with COSMIC. If you need GNOME extensions, hot corners, and layout OSD out of the box, **Pop 22.04** or **Ubuntu 24.04 + GNOME** remain options. This repo documents making Pop 24 tolerable without forking COSMIC.
