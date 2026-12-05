# Formbot Marathon IDEX: setup, calibration and mods

Setup notes, tested settings, manuals and printable mods for the **Formbot Marathon** (BIG series) IDEX 3D printer, from a printer that is used to make fixtures and functional parts in a machine shop. The goal is **dimensional accuracy and repeatability**, not just good-looking test prints.

Maintained by **John Hughes, Hughes Services**.

> Everything here was done on one printer. Your printer's offsets (probe Z offset, bed mesh, skew) will be different. Use the method, not the numbers, unless the doc says a value carries over.

## What's in here

| Folder | What it holds |
|--------|---------------|
| [`docs/USER_MANUAL.md`](docs/USER_MANUAL.md) | How to run the printer day to day: start-up, loading filament, slicing, first layer, shutdown, maintenance |
| [`docs/ELECTRICAL_MANUAL.md`](docs/ELECTRICAL_MANUAL.md) | Mainboard (BTT Manta M8P V1.1 + CB1), every pin used, motors, heaters, sensors, fans, power |
| [`docs/PARTS_LIST.md`](docs/PARTS_LIST.md) | Parts on this printer, replacement parts, fasteners, and parts for the mods |
| [`docs/TROUBLESHOOTING.md`](docs/TROUBLESHOOTING.md) | Problems found while setting the printer up, what caused them, and the fix |
| [`config/`](config/) | Klipper changes made on top of Formbot's stock config |
| [`slicer/prusaslicer/`](slicer/prusaslicer/) | Tested PrusaSlicer print, filament and printer presets |
| [`calibration/`](calibration/) | Calibration method and results: extruder, PID, probe, mesh, pressure advance, size/shrink coupon, skew |
| [`mods/`](mods/) | Printable upgrades. Done: HDMI5 V1.2 screen case. Planned: dryer shelf, runout sensors, chamber camera |
| [`CHANGELOG.md`](CHANGELOG.md) | **Every change made to the printer, with the date.** Start here to see what has been done. |

## Quick start (for another Marathon owner)

1. Keep Formbot's stock config installed through the Mainsail Update Manager (the `Marathon` component). Don't edit Formbot's files: they get overwritten on update.
2. Add the overrides from [`config/printer_overrides.cfg`](config/printer_overrides.cfg) to the **bottom** of your `printer.cfg`, then work through [`calibration/README.md`](calibration/README.md) and replace every value marked *machine specific* with your own.
3. Import the presets from [`slicer/prusaslicer/`](slicer/prusaslicer/) and use the **M_Mono_0.4 nozzle** printer preset. The Formbot PLA filament presets have a fan bug (see [TROUBLESHOOTING](docs/TROUBLESHOOTING.md#9-formbot-pla-presets-turn-the-fan-off-on-overhangs)).
4. Print a Benchy, then the calibration coupon.

## Machine at a glance

| Item | This printer |
|------|-------------|
| Printer | Formbot Marathon IDEX, BIG series. 335 x 300 x 290 mm (single mode) |
| Controller | BIGTREETECH Manta M8P V1.1 with CB1 compute module |
| Firmware | Klipper v0.13.0 (dev channel), Moonraker, Mainsail, KlipperScreen |
| Extruders | 2 x Orbiter 2.0 (direct drive) |
| Hot ends | 2 x Trianglelab TD6S 24 V, model A (separate heatbreak + V6 nozzle, CHC ceramic core, 104NT-4 thermistor). Replaced the stock hot ends |
| Nozzle | 0.4 mm on T0 |
| Bed | 3 independent Z motors on ball screws (Z-tilt), textured PEI sheet |
| Probe | Inductive probe on T0 |
| Screen | BTT HDMI5 V1.2 in a remixed case (see [mods](mods/hdmi5-v1.2-screen-case/)) |
| Slicer | PrusaSlicer 2.9.x |

Status: **T0 (left head) fully set up and calibrated for PLA. T1 (right head) not set up yet.** See the [CHANGELOG](CHANGELOG.md).

## How this repository works (for readers new to GitHub)

- A **repository** ("repo") is a project folder kept on GitHub. Anyone can read it and download it with the green **Code → Download ZIP** button.
- Every change is saved as a **commit** with a short note of what changed. Click **Commits** (or the clock icon) on the main page to see the full history, who changed what, and when.
- The human-readable history is in [`CHANGELOG.md`](CHANGELOG.md): newest first, one dated entry per change.
- Questions or problems: open an **Issue** (the Issues tab). Suggested changes: open a **Pull Request**.

## Credits and licence

- Stock config, slicer profiles, manuals and mod originals: **Formbot / Vivedino**, [FORMBOT/Marathon_UpdateManager](https://github.com/FORMBOT/Marathon_UpdateManager) (GPL-3.0). HDMI5 case original by Dr. Ing. Dan Andrei Marinescu.
- Klipper: [Klipper3d/klipper](https://github.com/Klipper3d/klipper). BTT hardware docs: [bigtreetech](https://github.com/bigtreetech).
- Setup, calibration, documentation and remixes: **John Hughes, Hughes Services**.

Licensed under the **GNU General Public License v3.0** ([`LICENSE`](LICENSE)), the same licence as Formbot's files that this work builds on.

No warranty. Working on a 24 V / mains-powered machine with heaters is at your own risk: power off and unplug before touching wiring.
