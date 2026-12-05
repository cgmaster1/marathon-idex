# Klipper config

This printer runs **Formbot's stock config** from the Mainsail Update Manager (`config/0__Marathon/`, source: [FORMBOT/Marathon_UpdateManager](https://github.com/FORMBOT/Marathon_UpdateManager)). Formbot's files are **not** copied here: install them through the Update Manager so you get their updates.

`printer.cfg` includes `0__Marathon/1__Formbot_Default__CFG/M1__Formbot_Marathon.cfg`, and all changes for this printer are added at the bottom of `printer.cfg`:

| File | What |
|------|------|
| [`printer_overrides.cfg`](printer_overrides.cfg) | Thermistor type for TD6S hot ends, T0 PID, pressure advance, bed mesh zero reference. Notes on the saved probe offset, mesh and skew |

## How to apply

1. Mainsail → Machine → `printer.cfg` → paste the override block at the bottom, **above** the `#*# <---------------------- SAVE_CONFIG` section.
2. Save & Restart.
3. Re-run PID for your own hot ends: `PID_CALIBRATE HEATER=extruder TARGET=205`, then `SAVE_CONFIG`.

Tip: use **Save & Restart** / `RESTART` for edits. On this printer one `SAVE_CONFIG` dropped the CB1 off Wi-Fi; a plain restart never has.

## Differences from Formbot stock (summary)

| Setting | Formbot | This printer | Why |
|---------|---------|--------------|-----|
| `[extruder]` / `[extruder1]` `sensor_type` | EPCOS 100K B57560G104F | ATC Semitec 104NT-4-R025H42G | TD6S CHC core thermistor |
| T0 PID | 27.8 / 2.36 / 105 | 11.593 / 1.154 / 29.127 | Retuned for TD6S |
| T0 `pressure_advance` | 0.025 | 0.045 | PA tower, PLA, 0.4 nozzle |
| `[bed_mesh] zero_reference_position` | not set | 216, 130.5 | See TROUBLESHOOTING #11 |
| `[skew_correction]` profile | none | SKEW1 (0.05°) | Coupon #1 |
