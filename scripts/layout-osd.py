#!/usr/bin/env python3
"""Center-screen layout OSD. Click-through, no focus grab."""

from __future__ import annotations

import sys
from pathlib import Path

LABELS = {
    "us": "English (US)",
    "ru": "Русский",
    "il": "עברית",
}

DISPLAY_MS = 300
CSS_PATH = Path.home() / ".config/layout-osd/style.css"


def main() -> int:
    code = sys.argv[1] if len(sys.argv) > 1 else "us"
    text = LABELS.get(code, code)

    import cairo
    import gi

    gi.require_version("Gdk", "3.0")
    gi.require_version("Gtk", "3.0")
    gi.require_version("GtkLayerShell", "0.1")
    from gi.repository import Gdk, GLib, Gtk, GtkLayerShell

    if CSS_PATH.is_file():
        provider = Gtk.CssProvider()
        provider.load_from_path(str(CSS_PATH))
        screen = Gdk.Screen.get_default()
        if screen is not None:
            Gtk.StyleContext.add_provider_for_screen(
                screen,
                provider,
                Gtk.STYLE_PROVIDER_PRIORITY_APPLICATION,
            )

    window = Gtk.Window()
    window.set_decorated(False)
    window.set_resizable(False)
    window.set_accept_focus(False)
    window.set_can_focus(False)
    window.set_app_paintable(True)
    window.set_type_hint(Gdk.WindowTypeHint.NOTIFICATION)
    window.set_skip_taskbar_hint(True)
    window.set_skip_pager_hint(True)

    transparent = Gdk.RGBA(0.0, 0.0, 0.0, 0.0)
    window.override_background_color(Gtk.StateFlags.NORMAL, transparent)

    badge = Gtk.EventBox()
    badge.get_style_context().add_class("osd-badge")

    label = Gtk.Label(label=text)
    label.set_margin_top(8)
    label.set_margin_bottom(8)
    label.set_margin_start(20)
    label.set_margin_end(20)
    badge.add(label)

    align = Gtk.Alignment.new(0.5, 0.5, 0.0, 0.0)
    align.add(badge)
    window.add(align)

    GtkLayerShell.init_for_window(window)
    GtkLayerShell.set_layer(window, GtkLayerShell.Layer.OVERLAY)
    GtkLayerShell.set_keyboard_interactivity(window, False)

    for edge in (
        GtkLayerShell.Edge.LEFT,
        GtkLayerShell.Edge.RIGHT,
        GtkLayerShell.Edge.TOP,
        GtkLayerShell.Edge.BOTTOM,
    ):
        GtkLayerShell.set_anchor(window, edge, True)

    def make_click_through(_widget) -> None:
        gdk_window = window.get_window()
        if gdk_window is not None:
            gdk_window.input_shape_combine_region(cairo.Region(), 0, 0)

    window.connect("realize", make_click_through)
    window.show_all()

    def close() -> bool:
        window.destroy()
        Gtk.main_quit()
        return False

    GLib.timeout_add(DISPLAY_MS, close)
    Gtk.main()
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except Exception:
        raise SystemExit(1)
