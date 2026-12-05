# User's Manual: Formbot Marathon IDEX

Day-to-day operation of the printer as set up in this repository. For assembly, belts and mechanical adjustments use Formbot's assembly manual: [Assembly_Manual_Marathon_3D_printer_BIG_Series](https://github.com/FORMBOT/Marathon_UpdateManager/tree/main/4__Formbot__Assebly_Manual).

## 1. Machine basics

- **Two independent heads (IDEX).** T0 = left head (has the Z probe). T1 = right head. Modes: Mono (T0 only), Dual (two materials), Copy and Mirror (two parts at once).
- **Current status: use T0 / Mono mode.** T1 is not set up yet (see [CHANGELOG](../CHANGELOG.md#open-items)).
- Build volume (Mono): 335 x 300 x 290 mm. Klipper coordinates: X 0..359, Y 0..308 (Y0 = front), Z −5..290. Bed centre is about X194 Y143.
- Interfaces: the **touch screen** on the printer (KlipperScreen), or **Mainsail** in a web browser at the printer's network address (or `http://<hostname>.local`).

## 2. Power on and off

**On:** main switch. Wait about a minute for the CB1 to boot and Klipper to show *Ready*.

**Off:**
1. Let the hot ends cool below 50 °C (hot end fans keep running until then).
2. Run the `Power_OFF` macro (or Mainsail → power menu → shutdown) **before** the main switch. Hard power-offs can corrupt the SD card.

Prints sliced with the end G-code `end_print_off` switch the printer off by themselves after the print. The web interface going offline then is normal.

**Idle timeout:** heaters set by hand switch off after 10 minutes with no commands. For a long soak run `SET_IDLE_TIMEOUT TIMEOUT=5400` first.

## 3. Loading and unloading filament

1. Heat the head to the filament's temperature (PLA 200 °C). Loading is blocked below 190 °C.
2. Feed the filament through the PTFE tube into the Orbiter until it grips (or use the head's load button / the `filament_load_t0` macro).
3. Extrude until clean plastic comes out, then clean the nozzle.
4. Unload with the unload button or `filament_unload_t0`.

Dry hygroscopic filament before use (fine hairs/stringing on PLA was traced to an undried spool). Note: the T0 runout sensor is currently unreliable; don't rely on it for long unattended prints.

## 4. Slicing (PrusaSlicer)

Use the presets in [`slicer/prusaslicer/`](../slicer/prusaslicer/):

| Setting | Preset |
|---------|--------|
| Printer | **M_Mono_0.4 nozzle** |
| Print | **0.2mm 0.4nozzle CAL1 @Marathon** |
| Filament | **PLA 200 v2 @Marathon** |

- The printer preset's start G-code does everything: heats bed and nozzle, waits 60 s, runs `start_print` (home, Z-tilt, load bed mesh), brushes the nozzle, lays a purge line at the front (Y1), loads the skew correction.
- **Never use a home-made printer profile** without that start G-code. That was the main cause of failed first layers.
- Send to the printer: set up a *Physical Printer* in PrusaSlicer (type OctoPrint/Klipper, host = the printer's address) and use **Send to printer**, or upload the G-code in Mainsail.
- Supports are **off** by default. Turn them on per part if needed.

## 5. Running a print

1. Clean the PEI sheet (isopropyl alcohol; dish soap and water now and then). No fingerprints on the print area.
2. Check the sheet is the right side up (textured or smooth, see section 6).
3. Start the print from the screen or Mainsail. **Watch the first layer**: lines should be slightly flattened and fused to each other, with no gaps and no ridges.
4. When it finishes, let the bed cool, then flex the sheet to release the part.

## 6. Bed sheet: textured vs smooth

- The probe Z offset on this printer was set on the **textured** side.
- On the textured side, bottom faces come out about **0.2–0.25 mm taller** than drawn (plastic fills the texture valleys). For height-critical parts use the smooth side, put a non-critical face down, or draw the bottom 0.2 mm short.
- The smooth side needs the Z offset about 0.2 mm lower (redo the paper test).

## 7. Calibration routine (when to redo what)

| After | Redo |
|-------|------|
| Nozzle or hot end change / tightening | Probe Z offset (`Calibrate_Probe_Offset`, then `Apply_Probe_Offset`), PID, check for leaks |
| Moving or knocking the bed, big temperature changes | Bed mesh (`mesh_leveling`, then `save_mesh`) |
| New material or nozzle size | Pressure advance tower, then a calibration coupon for size/shrink |
| Belt work | Coupon (size and skew) |

Details and results: [`calibration/README.md`](../calibration/README.md).

## 8. Useful macros

| Macro | What it does |
|-------|-------------|
| `start_print` | Home, Z-tilt, load bed mesh `mesh1` (called by the slicer start G-code) |
| `end_print` | Park, heaters off, printer stays on |
| `end_print_off` | Same, then **switches the printer off** |
| `brush_T0` / `brush_T1` | Wipe the nozzle on the brush |
| `mesh_leveling` | Heat bed to 70 °C, Z-tilt, 6x6 mesh |
| `save_mesh` | Save the mesh |
| `Calibrate_Probe_Offset` / `Apply_Probe_Offset` | Paper test for the probe Z offset / save it |
| `Print_heads_Z_leveling` | Level T1 nozzle height to T0 (manual section 4.7) |
| `T0` / `T1` | Select a head |
| `Power_OFF` | Switch the printer off |
| `CASELIGHT_ON` / `CASELIGHT_OFF` | Chamber light |

## 9. Maintenance

| Interval | Task |
|----------|------|
| Every print | Clean the sheet, check the brush is clear of plastic |
| Weekly / 50 h | Check for plastic leaking at the top of the heater core; clean the nozzle; check PTFE tubes for wear at the fittings |
| Monthly | Belt tension (Formbot manual), wipe the linear rails, check that Z ball screws are clean |
| After any hot end work | Hot-tighten the nozzle (hold the ceramic core on its flats, 1/8 turn past snug, 1–2 N·m), redo the probe offset and PID |
| Before updates | Back up the `config` folder from Mainsail |

**Updates:** Mainsail → Machine → Update Manager. Update Klipper, Moonraker, Mainsail, KlipperScreen and the `Marathon` component. Skipping the CB1 *System* (OS) packages is fine and is what this printer does.

**Never push the bed by hand.** The Z ball screws back-drive and the bed goes out of tram. See [TROUBLESHOOTING](TROUBLESHOOTING.md#5-bed-knocked-out-of-tram) to recover.

## 10. When something goes wrong

See [TROUBLESHOOTING.md](TROUBLESHOOTING.md).
