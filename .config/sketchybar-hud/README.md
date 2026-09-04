# sketchybar-hud

A notch-style HUD island for volume, brightness, microphone and now playing.
Modelled on [Dynamic-Island-Sketchybar](https://github.com/crissNb/Dynamic-Island-Sketchybar),
rebuilt against this repo's One Dark palette and without the C helper.

```
              ╭──────────────────────────╮
              │  󰕾   ▇▇▇▇▇▇▇▁▁▁▁   62%   │
              ╰──────────────────────────╯
[  1 2 3  Ghostty ]                 [ 󰃶 󰙩 󰖩 󰕾 󰍬 ]
```

## How it works

It is a **second sketchybar instance**. sketchybar derives both its mach service
name (`git.felix.<argv[0]>`) and its config directory (`~/.config/<argv[0]>`)
from the name it was invoked as, so a `sketchybar-hud` symlink to the same
binary gives a completely independent bar that reads this directory. The main
`sketchybarrc` starts it; nothing else is shared except `colors.sh` and
`icons.sh`, which both bars source so the palettes cannot drift apart.

The bar sits `HUD_CORNER_RADIUS` points *above* the top of the screen. An idle
height of exactly that radius therefore puts all of it off screen — no
`bar.hidden` toggling needed — and growing the height is what makes the island
appear to slide out of the top edge. Width is animated through `bar.margin`.

**Screen width** is measured, not configured: `hud.probe` is a 1pt invisible
item pinned to the right edge of the bar, so `probe.origin.x + probe.width +
bar.margin` is the screen width in points. That beats `system_profiler`, which
reports pixels and would be off by 2x on a Retina panel. It is re-measured on
`display_change`.

**Bursts** (holding a volume key) are handled with a generation counter rather
than `pkill`: every event bumps the counter and schedules a close that only
fires if it is still the newest one. Nothing races and nothing is killed
mid-animation.

## Events

| Island     | Source                                                              |
| ---------- | ------------------------------------------------------------------- |
| Volume     | sketchybar `volume_change`                                            |
| Brightness | sketchybar `brightness_change`                                        |
| Mic        | `mic_input_volume_change`, raised by the main config's `mic_listener.swift`, which fires both instances |
| Now playing| sketchybar `media_change` for the play state, `nowplaying-cli` for the metadata |

## The native macOS overlay

This HUD draws **alongside** the system overlay; it does not remove it.

Disabling `OSDUIHelper` requires SIP to be off — with SIP engaged every route is
refused (`launchctl bootout` → `150: Operation not permitted`, `launchctl kill`
→ `Not privileged to signal service`, and `killall` exits 0 without touching the
process). The only SIP-compatible way to suppress it is to stop macOS from ever
seeing the key: map `f10`/`f11`/`f12` in Karabiner-Elements to a
`shell_command` that sets the volume itself. Not wired up here.

## Notched displays

Geometry is tuned for an external monitor (`HUD_NOTCH_HEIGHT=0`). On the
built-in panel the island would open *behind* the notch, so set
`HUD_NOTCH_HEIGHT` to the notch height in points (~37 on an M3 Air) and both the
open height and the content offset follow automatically. It is a static setting,
not auto-detected — undocking does not switch it.

## Configuration

Everything is in `config.sh` — geometry, animation timings, hold durations, and
a feature flag per island (`HUD_VOLUME_ENABLED`, `HUD_BRIGHTNESS_ENABLED`,
`HUD_MIC_ENABLED`, `HUD_MUSIC_ENABLED`). Colours are in `colors.sh`, which
sources the main bar's palette.

Reload with `sketchybar --reload` (the main config restarts this instance), or
run `sketchybar-hud` directly. Stop it with `pkill -x sketchybar-hud`; to keep
it stopped, set the flags in `config.sh` to `0` or drop the block at the end of
the main `sketchybarrc`.

## Requirements

- `sketchybar` ≥ 2.24 (needs the `slider` component and `--animate`)
- `jq`
- `nowplaying-cli` (optional; only the now playing island needs it)
- a `sketchybar-hud` symlink to the sketchybar binary — see `install.sh`
