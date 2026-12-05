# Parts List: Formbot Marathon IDEX (this printer)

Parts on this printer as it runs today, spares worth keeping, and parts for the mods. Items marked **(changed)** differ from the stock Formbot build. Items marked **TBD** are still to be filled in.

## Electronics

| Qty | Part | Notes |
|-----|------|-------|
| 1 | BIGTREETECH Manta M8P **V1.1** mainboard | Stock. Klipper MCU firmware v0.13.0 |
| 1 | BIGTREETECH CB1 compute module | Stock. Runs Klipper host, Moonraker, Mainsail, KlipperScreen |
| 8 | TMC2209 stepper drivers (UART) | X1, X2, Y, Z, Z1, Z2, E0, E1 |
| 1 | 24 V power supply | Stock. Rating: TBD (read the PSU label) |
| 1 | BIGTREETECH HDMI5 **V1.2** 5 in. capacitive touch screen, 800 x 480 | **(changed)** Replaces the stock SPI TFT35. HDMI + USB cables from the CB1 |
| 1 | Inductive Z probe | Stock, on T0 carriage. Pin PC0 |
| 3 | Endstop switches (X1, X2, Y) | Stock |
| 2 | Filament sensor + unload button sets (T0, T1) | Stock. T0 sensor under investigation |
| 4 | 100K NTC thermistors (bed, chamber) | Stock, EPCOS 100K curve |

## Motion

| Qty | Part | Notes |
|-----|------|-------|
| 3 | Z ball screws with stepper motors | Stock, rotation_distance 4 mm. Independent, for Z-tilt |
| 1 | X stepper per carriage (2) + Y stepper | Stock |
| – | GT2 belts | Stock. rotation_distance X 31.96, Y 39.92 (Formbot calibrated) |
| 2 | **Orbiter 2.0** direct-drive extruders | Stock. rotation_distance 4.637, verified 99.8 mm per 100 mm |

## Hot ends and wiring

| Qty | Part | Notes |
|-----|------|-------|
| 2 | **Trianglelab TD6S 24 V hot end, model A** | **(changed)** Replaced stock hot ends after the T0 heater failed open (Nov 2025). Model A = separate thin-wall bi-metal heatbreak + V6/M6 nozzle in a CHC ceramic heater core with built-in 104NT-4 thermistor. Klipper `sensor_type: ATC Semitec 104NT-4-R025H42G` |
| 1+ | V6 / M6 nozzle, **0.4 mm**, brass | Fitted on T0. T1 size: TBD |
| – | Trianglelab TD6S volcano-length nozzles ("type A") | On order (Nov 2026), for higher flow and abrasive materials. Hardened sizes: TBD |
| – | Trianglelab **TUN Pro** one-piece nozzle/heatbreak ("type B") | On order. No nozzle-to-heatbreak joint, so it cannot leak there |
| 2 | Silicone socks for TD6S CHC core | Spare recommended |
| 2 sets | **Heater connectors: Formbot factory connectors, reused** | The printer-side plugs on the head harness were kept. Only the matching mating ends were crimped onto the new TD6S heater leads. **Type / part number: to confirm from a photo** |
| 2 sets | **Thermistor connectors: Formbot factory connectors, reused** | Same approach: matching mating ends crimped onto the TD6S thermistor leads. **Type / part number: to confirm from a photo** |

Hot end installation notes (from the leak found 2026-11-03):
- The nozzle must seat against the **heatbreak**, not bottom out on the heater core. Leave about 0.5 mm gap between the nozzle hex and the core.
- Hot-tighten at working temperature, holding the **ceramic core on its flats** (never through the heatbreak or heatsink). About 1/8 turn past hand-tight, roughly 1–2 N·m. The ceramic core cracks if over-tightened.

## Bed

| Qty | Part | Notes |
|-----|------|-------|
| 1 | Spring-steel sheet, textured PEI (one textured side, one smooth) | Stock. Textured side adds about +0.2–0.25 mm to bottom-face heights (see calibration) |

## Fasteners and consumables used in mods

| Qty | Part | Used in |
|-----|------|---------|
| 4 | M3 brass heat-set inserts | HDMI5 case |
| 4 | M3 x 10 socket head cap screw, DIN 912 | HDMI5 case cover |
| 2 | M3 x 8 socket head cap screw, DIN 912 | HDMI5 case to frame |
| 1 | Short / thin HDMI cable | HDMI5 screen |

## Planned upgrades (parts to be added)

| Part | Status |
|------|--------|
| Creality filament dryer + printed shelf mount | Planned |
| Filament feed / runout sensors | Planned |
| Chamber camera + printed mount | Planned |

## Spares worth keeping

- 1 complete TD6S hot end (or a heater core + heatbreak), 2–3 nozzles per size in use
- Mating heater and thermistor connector housings + crimp pins (to match the factory head harness)
- 1 TMC2209 driver
- Spare PTFE tube (1.75 mm filament, 4 mm OD) and couplers
- Spare CB1 SD card image (back up before updates)
