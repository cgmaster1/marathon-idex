# Calibration

The order used on this printer, the method, and the results. Results are for **T0, TD6S hot end, 0.4 mm nozzle, PLA**, textured PEI sheet. Your numbers will differ; the method carries over.

| # | Step | Method | Result on this printer |
|---|------|--------|------------------------|
| 1 | Nozzle seated, no leaks | Hot-tighten at temperature (see Parts List) | Done 2026-11-07 |
| 2 | Thermistor type | Cold reading must match room temperature | 104NT-4 curve |
| 3 | PID | `PID_CALIBRATE HEATER=extruder TARGET=205` with part fan at 100 % | Kp 11.593, Ki 1.154, Kd 29.127. About 6 °C overshoot on heat-up with fan off |
| 4 | Extruder steps | Mark 120 mm, extrude 100 mm slowly, measure | 99.8 mm. `rotation_distance` 4.637 unchanged; flow trimmed in the slicer (EM 0.98) |
| 5 | Nozzle size check | Slow extrusion strand, caliper | 0.47 mm at 0.5 mm/s → 0.4 nozzle confirmed |
| 6 | Probe repeatability | `PROBE_ACCURACY` (10 samples) | Range 0.013 mm, σ 0.004 |
| 7 | Probe Z offset | `Calibrate_Probe_Offset` paper test at bed 60 °C, `Apply_Probe_Offset` | Machine specific. Redo after any nozzle work |
| 8 | Z-tilt | `Z_TILT_ADJUST` (runs in every `start_print`) | Converges to 0.003–0.02 mm in 1–2 retries |
| 9 | Bed mesh | Soak 10 min at bed 60 / nozzle 200, then `mesh_leveling`, `save_mesh`. Needs `zero_reference_position` | Range 0.29 mm, +0.002 at the home point |
| 10 | Pressure advance | Tower, see below | **0.045** |
| 11 | Size, shrink, skew | Calibration coupon, see below | XY comp +0.03 mm, shrink 0.07 %, skew 0.05° |

## Pressure advance tower

A G-code file written directly (no slicer): 100 x 100 mm hollow square, 2 walls, 0.3 mm layers, 100 mm/s, with

```
SET_VELOCITY_LIMIT SQUARE_CORNER_VELOCITY=1 ACCEL=500
TUNING_TOWER COMMAND=SET_PRESSURE_ADVANCE PARAMETER=ADVANCE START=0 FACTOR=.005
```

PA = 0.005 x height in mm. Ends with `end_print`, then send `RESTART` to clear the tuning tower. Read the height where the corners are sharpest with no bulge before and no gap after.

Result (PLA 200 v2, 0.4 nozzle): corner bulge gone by 9–10 mm, clean to about 17.5 mm, blobby above → **0.045**.

## Calibration coupon

140 x 140 mm square frame with four 52 mm pockets, square and round bosses, a 40 mm column, a hole bar (Ø3–Ø12) and a matching pin strip. Measured with a 200 mm caliper. *(Model files to be added to this folder.)*

**Coupon #1** (Formbot-based settings, no compensation): outside sides 139.79–139.88 (−0.12 to −0.21), pockets 52.04, holes about −0.08 → XY size compensation +0.03, shrink 0.07 %, skew 0.05°.

**Coupon #2** (CAL1 + PLA 200 v2 with the compensation): outside sides **140.00 / 140.00 / 140.00 / 139.96**, pockets 52.02, square boss 15.02, column 15.00. **Compensation validated.** Skew effect too small to confirm with a caliper.

## Design rules for PLA parts (CAL1 + PLA 200 v2)

| Feature | Prints as |
|---------|-----------|
| Outside dimensions, square bosses | Nominal ±0.03 mm |
| Pockets | +0.02 mm |
| Round pins | −0.07 mm |
| Holes | −0.19 mm. Ream, or draw +0.2 mm |
| Printed pin into printed hole, slip fit | Draw the pin 0.30 mm under the hole |
| Bottom face on textured sheet | +0.25 mm taller |
| Tall thin posts (15 x 15 x 40) | Up to −0.3 mm short at the top |
| Ø3 pins | Too weak in PLA, avoid |

## Skew (optional, needs better measuring than a caliper)

Measure the four outer walls of a coupon mid-height (CMM or square + feelers on a surface plate), then:

```
SET_SKEW XY=<AC>,<BD>,<AD>
SKEW_PROFILE SAVE=SKEW1
SAVE_CONFIG
```

Corner naming (Klipper): A front-left, B back-left, C back-right, D front-right. The printer preset's start G-code loads SKEW1 after the purge line.
