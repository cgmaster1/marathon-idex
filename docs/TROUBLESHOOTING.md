# Troubleshooting: problems found and fixed

Real problems found while commissioning this printer, in the order they were found. Each has the symptom, the cause, and the fix.

## 1. First layer fails / prints cancelled in the first minute
**Symptom:** prints failing in the first few layers; many jobs cancelled at 40–140 s.
**Cause:** a home-made "Untitled" printer profile in PrusaSlicer (start G-code was just `G28` + `G1 Z5`, absolute E, no purge). Nothing ran `start_print`, so no Z-tilt, no bed mesh, no nozzle brush, no purge line.
**Fix:** use Formbot's `M_Mono_0.4 nozzle` printer preset (in [`slicer/prusaslicer/printer`](../slicer/prusaslicer/printer/)). Also turn supports **off** in Formbot's 0.2 mm print preset for a Benchy (it ships with auto supports on).

## 2. Nozzle too high on the first layer
**Cause:** probe Z offset too small. **Fix:** redo `Calibrate_Probe_Offset` (paper test) with the bed at 60 °C and save with `Apply_Probe_Offset`. Redo it after **any** nozzle or hot end work.

## 3. Hot end heater failed open
T0 heater (pin PE3) failed at about 221 °C. Both hot ends replaced with Trianglelab TD6S. See the [Parts List](PARTS_LIST.md#hot-ends-and-wiring).

## 4. "No trigger on probe after full movement"
Probe not triggering, and the first Z-tilt afterwards found the three Z screws 3 mm out. Probe triggering fixed (wiring/height). If the bed is badly tilted: `G28`, `SET_KINEMATIC_POSITION Z=25`, `Z_TILT_ADJUST HORIZONTAL_MOVE_Z=45 RETRIES=10`, then `G28` and a normal `Z_TILT_ADJUST`.

## 5. Bed knocked out of tram
**Never push on the bed by hand** (the ball screws back-drive): once that put 18.5 mm of tilt in. Recover as in item 4.

## 6. Web interface goes offline after a print
Normal: the end G-code `end_print_off` switches the printer off through the Power pin. Not a CB1 fault.

## 7. Purge line starts thin
The nozzle is brushed and then waits for temperature, so it oozes and the first cm of the purge line is dry. Cosmetic; the skirt finishes priming. Optional fix: add `G1 E10 F300` after `M109` and before `brush_T[initial_tool]` in the printer start G-code.

## 8. Plastic leaking from the top of the heater core
**Symptom:** molten plastic coming out around the heatbreak mid-print, building a blob on the core/sock.
**Cause:** TD6S model A has a separate nozzle and heatbreak. The nozzle had never been hot-tightened after the swap and was more than a turn short of sealing on the heatbreak.
**Fix:** hot-tighten at temperature, holding the ceramic core on its flats, until the nozzle seats on the heatbreak (keep about 0.5 mm gap between nozzle hex and core). 1/8 turn past hand-tight, about 1–2 N·m. Then redo the probe offset. If it leaks again, use the one-piece TUN nozzle.

## 9. Formbot PLA presets turn the fan off on overhangs
**Symptom:** ragged overhangs, stringing, gaps in top surfaces (Benchy roof), on the stock Formbot PLA presets.
**Cause:** every Formbot PLA preset (190/205/215/230, and PETG/ABS) has `enable_dynamic_fan_speeds = 1` with all `overhang_fan_speed` values at 0, so the part fan is commanded to **0 % on every overhang**. They also use extrusion multiplier 0.91 (under-extrusion) and max volumetric speed 18. The Formbot TPU 95A preset does not have the fan bug.
**Fix:** use [`PLA 200 v2 @Marathon`](../slicer/prusaslicer/filament/), or in any Formbot filament preset turn **Filament Settings → Cooling → Enable dynamic fan speeds** off.

## 10. Hot end temperature reads wrong
TD6S CHC cores use a 104NT-4 thermistor; Formbot's config uses EPCOS 100K. Change `sensor_type` (see [config](../config/printer_overrides.cfg)) and re-run PID.

## 11. First-layer height varies across the bed / tall parts off in height
**Cause:** bed mesh `fade_target: 0` while the mesh was not zero at the Z-home point (it read −0.08 there).
**Fix:** `zero_reference_position: 216, 130.5` in `[bed_mesh]` (the point under the probe when Z homes), then re-probe the mesh hot.

## 12. Seam lands on a corner and starves it
The outer perimeter seam sat on the same corner on every coupon. Keep measured corners away from the seam (seam painting, or a notch on a face you don't care about).

## 13. Bumps at corners and seams
Pressure advance at Formbot's 0.025 was too low. Tower gave **0.045** for PLA on a 0.4 nozzle. PA is per material and nozzle: re-run it for each.

## 14. Filament sensor T0 reads empty with filament loaded
Open. Check the switch and wiring in the Orbiter, or the `runnout_init_t0` / `startload_t0` macros. Don't rely on runout detection on T0 until fixed.

## 15. CB1 drops off Wi-Fi after `SAVE_CONFIG`
Seen once. Needed a hard power cycle. Use `RESTART` for config edits where possible.

## Heaters switch off by themselves
Klipper's idle timeout is 10 minutes. For a long heat-soak, run `SET_IDLE_TIMEOUT TIMEOUT=5400` first.
