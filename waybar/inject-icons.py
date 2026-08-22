#!/usr/bin/env python3
"""Write Nerd Font glyphs into config.jsonc.

The codepoints live here as ASCII \\uXXXX escapes because literal Private Use
Area characters do not survive every editor/tooling round-trip - they get
silently dropped, which leaves the bar rendering bare numbers with no icons.
Keeping them as escapes in this script means the glyphs can always be
regenerated:  python3 inject-icons.py

Every codepoint below was verified present in JetBrainsMono Nerd Font with
    fc-list ":charset=<cp>" family
"""
import pathlib
import sys

CONFIG = pathlib.Path(__file__).with_name("config.jsonc")

WIFI = "\uf1eb"
WIRED = "\uf0e8"
WARN = "\uf071"
VOL_MUTE, VOL_LOW, VOL_HIGH = "\uf026", "\uf027", "\uf028"
HEADPHONE = "\uf025"
BOLT, PLUG = "\uf0e7", "\uf1e6"
BATT = ["\uf244", "\uf243", "\uf242", "\uf241", "\uf240"]

REPLACEMENTS = [
    ('"format-wifi": "  {bandwidthDownBytes}"',
     f'"format-wifi": "{WIFI}  {{bandwidthDownBytes}}"'),
    ('"format-ethernet": "  {bandwidthDownBytes}"',
     f'"format-ethernet": "{WIRED}  {{bandwidthDownBytes}}"'),
    ('"format-disconnected": "  offline"',
     f'"format-disconnected": "{WARN}  offline"'),
    ('"format-muted": " muted"',
     f'"format-muted": "{VOL_MUTE} muted"'),
    ('"headphone": ""', f'"headphone": "{HEADPHONE}"'),
    ('"headset": ""', f'"headset": "{HEADPHONE}"'),
    ('"default": ["", "", ""]',
     f'"default": ["{VOL_MUTE}", "{VOL_LOW}", "{VOL_HIGH}"]'),
    ('"format-charging": " {capacity}%"',
     f'"format-charging": "{BOLT} {{capacity}}%"'),
    ('"format-plugged": " {capacity}%"',
     f'"format-plugged": "{PLUG} {{capacity}}%"'),
    ('"format-icons": ["", "", "", "", ""]',
     '"format-icons": [' + ", ".join(f'"{b}"' for b in BATT) + ']'),
]

text = CONFIG.read_text(encoding="utf-8")
missed = []
for old, new in REPLACEMENTS:
    if new in text:
        continue  # already injected
    if old not in text:
        missed.append(old)
        continue
    text = text.replace(old, new, 1)

if missed:
    print("could not find these targets (config edited?):", file=sys.stderr)
    for m in missed:
        print("   ", m, file=sys.stderr)
    sys.exit(1)

CONFIG.write_text(text, encoding="utf-8")
print(f"icons injected into {CONFIG}")
