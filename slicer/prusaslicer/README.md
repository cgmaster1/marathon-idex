# PrusaSlicer presets

Tested with PrusaSlicer 2.9.7 on a Marathon with a TD6S hot end, 0.4 mm nozzle, PLA.

| Type | File | Based on Formbot | Changes |
|------|------|------------------|---------|
| Print | `print/0.2mm 0.4nozzle CAL1 @Marathon.ini` | `0.2mm 0.4nozzle @Marathon` | Seam **aligned** (was nearest), infill **15 % cubic** (was 5 %), supports **off** (was auto), **XY size compensation +0.03 mm** |
| Filament | `filament/PLA 200 v2 @Marathon.ini` | `PLA _205 @Marathon` | **Dynamic fan speeds off** (Formbot bug: fan 0 % on overhangs), extrusion multiplier **0.98** (was 0.91), **200 °C** (205 first layer), max volumetric speed **12** mm³/s (was 18), **shrinkage compensation XY 0.07 %** |
| Printer | `printer/M_Mono_0.4 nozzle.ini` | `M_Mono_0.4 nozzle` | Defaults point at CAL1 / PLA 200 v2. Bed model/texture paths cleared (set your own) |

`printer/` also holds Formbot's bed model and texture (`STL_Marathon_BED_Mono_Dual.stl`, `Texture_printbed_marathon-MONO_Dual.png`).

> These .ini files were rebuilt from Formbot's 2024 profiles with the changes in the table. The values in the table are what was tested.

## Install

1. Copy each `.ini` into the matching folder: `%APPDATA%\PrusaSlicer\print\`, `...\filament\`, `...\printer\` (Windows; on Mac `~/Library/Application Support/PrusaSlicer/`).
2. Close **all** PrusaSlicer windows and reopen it. The presets appear in the drop-downs.
3. Printer Settings → General → Bed shape → set the custom model and texture to the files in `printer/`.
4. Add a Physical Printer (cog icon next to the printer drop-down): host type OctoPrint, address `http://<your-printer-address>`.

## Notes

- **XY size compensation and shrinkage** were measured on this printer with this PLA. Expect to need your own numbers: print the coupon in [`calibration/`](../../calibration/).
- Every new material or nozzle: copy CAL1 / PLA 200 v2, run a pressure advance tower and a coupon.
- Formbot's Dual / Copy / Mirror printer presets work the same way but need T1 set up first.
- Starting point for TPU: Formbot `TPU 95A @Marathon` (230 °C, bed 50, EM 1.05, 2.5 mm³/s, no fan bug). Reduce retraction to about 0.8–1 mm for the Orbiter and run its own PA tower.
