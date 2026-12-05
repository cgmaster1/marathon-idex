# Changelog

Every change to the printer, its config, slicer presets and mods. Newest first. Dates are YYYY-MM-DD.

Tags: **[HW]** hardware · **[CFG]** Klipper config · **[SLICER]** PrusaSlicer · **[CAL]** calibration · **[MOD]** printed mod · **[SW]** software update · **[DOC]** documentation

## 2026-12-05
- **[DOC]** Repository created: README, User's Manual, Electrical Manual, Parts List, Troubleshooting, config overrides, slicer presets, calibration notes.
- **[MOD]** HDMI5 V1.2 screen case **v9**: inner-wall relief (1.2 mm) along the bottom edge of the screen so the two gold LCD/touch flex cables aren't pinched; pin-hole at the end of the filled left cable slot closed. Replaces v6 (printed 2026-11-28; v7/v8 were not used). See [mods/hdmi5-v1.2-screen-case](mods/hdmi5-v1.2-screen-case/).

## 2026-11-28
- **[HW] [MOD]** BTT HDMI5 V1.2 touch screen installed in the v6 remix case (printed on T1 in black). Screen switched from SPI to HDMI on the CB1.

## 2026-11-16
- **[SW]** Klipper v0.13.0-820 → v0.13.0-827 (bug fixes) via Mainsail Update Manager. MCU firmware v0.13.0-148 still compatible, no reflash.
- **[SW]** KlipperScreen → v0.4.7-217. Moonraker v0.11.0-4, Mainsail v2.19.0, Formbot Marathon config already current.
- **[SW]** CB1 operating system packages (171) deliberately **not** upgraded: no printing benefit, and the CB1's Wi-Fi has been fragile.
- **[DOC]** Full backup of printer config, slicer settings and print files taken before a PC reinstall.

## 2026-11-08
- **[CAL]** Pressure advance T0 **0.025 → 0.045** (PA tower, PLA 200 v2, 0.4 nozzle). `smooth_time` 0.03.
- **[SLICER]** Presets cleaned up to one tested set: print `0.2mm 0.4nozzle CAL1 @Marathon`, filament `PLA 200 v2 @Marathon`, printer `M_Mono_0.4 nozzle`. Formbot's other presets archived, not deleted. Dual / Copy / Mirror printer presets kept, marked "head 2 not set up".
- **[CAL]** Calibration coupon #2 printed and measured: XY size compensation (+0.03 mm) and filament shrink compensation (0.07 %) **validated**, outside sizes within ±0.03 mm. Skew result unresolved (beyond caliper resolution).
- **[CFG]** `bed_mesh` `zero_reference_position: 216, 130.5` (the Z-home point). Mesh re-probed hot (bed 60 / nozzle 200, 10-min soak). Fixes position-dependent first-layer height.
- **[CFG]** Skew profile `SKEW1` saved (`xy_skew` 0.000816, about 0.05°) from coupon #1. Loaded by the start G-code after the purge line.
- **[SLICER]** CAL1 print preset: seam aligned, 15 % cubic infill, supports off, `xy_size_compensation` 0.03. PLA 200 v2: shrinkage compensation XY 0.07 %.

## 2026-11-07
- **[HW]** T0 nozzle hot-tightened and seated against the heatbreak. Fixed molten plastic leaking at the top of the heater core. Nozzle tip moved up 1.36 mm.
- **[CFG]** Thermistor type for both hot ends changed from `EPCOS 100K B57560G104F` to `ATC Semitec 104NT-4-R025H42G` (matches the TD6S CHC core).
- **[CAL]** T0 PID tuned at 205 °C, part fan 100 %: Kp 11.593, Ki 1.154, Kd 29.127.
- **[CAL]** Probe Z offset redone after the nozzle work (paper test, textured sheet, bed 60 °C). Probe accuracy 0.013 mm range over 10 samples.
- **[CAL]** Extruder T0 checked: 100 mm commanded → 99.8 mm fed. `rotation_distance` 4.637 left as is.
- **[SLICER]** Filament `PLA 200 v2`: dynamic fan speeds off (Formbot bug), extrusion multiplier 0.91 → 0.98, 200 °C (205 first layer), max volumetric speed 12 mm³/s.
- **[CAL]** Benchy #2: overhangs, roof and chimney clean.

## 2026-11-03
- **[CAL]** Benchy #1 completed with the corrected printer preset. Leaking hot end found mid-print.

## 2026-11-02
- **[SLICER]** Replaced a home-made "Untitled" printer profile with Formbot's `M_Mono_0.4 nozzle` (it runs `start_print`: Z-tilt, bed mesh, nozzle brush, purge line). This was the main cause of first-layer failures.
- **[CAL]** Probe Z offset increased (nozzle had been too high on the first layer).
- **[HW]** Probe triggering fixed.

## 2025-11-28 (earlier history)
- **[HW]** T0 heater failed open at about 221 °C. Both hot ends replaced with Trianglelab TD6S 24 V model A.

## Open items
- [ ] **T1 (right head) setup:** check nozzle seating, PID tune, pressure advance, head-to-head Z levelling and XY offset print.
- [ ] Filament runout sensor T0 reads "empty" with filament loaded: check switch and wiring.
- [ ] TPU preset and pressure advance for TPU.
- [ ] Mods: dryer shelf, runout sensors, chamber camera mount (see [mods/planned](mods/planned/)).
- [ ] Skew: measure on a CMM or surface plate to confirm SKEW1.
