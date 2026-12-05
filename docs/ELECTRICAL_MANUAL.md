# Electrical Manual: Formbot Marathon IDEX (BTT Manta M8P V1.1 + CB1)

> **Safety.** The printer runs on mains power into a 24 V supply. Unplug the power cord before opening the electronics bay or touching any wiring. Heaters reach 300 °C+ and the bed 100 °C+. Wire every heater through a properly rated connector and crimp (see [Hot end wiring](#hot-end-wiring)).

Pin data comes from Formbot's stock Klipper config ([FORMBOT/Marathon_UpdateManager](https://github.com/FORMBOT/Marathon_UpdateManager), `1__Formbot_Default__CFG/`) as installed on this printer. Changes made on this printer are marked **(changed)**. Board connector names (which plug on the board each pin is) are in BTT's Manta M8P V1.1 pinout diagram: [bigtreetech/Manta-M8P](https://github.com/bigtreetech/Manta-M8P).

## 1. System overview

```
 Mains ──► Power switch / PSU (24 V) ──► Manta M8P V1.1 (motor + heater power)
                                         │
                                         ├─ CB1 compute module (Klipper host, Moonraker, Mainsail, KlipperScreen)
                                         │    ├─ Wi-Fi to shop network
                                         │    └─ HDMI + USB ─► BTT HDMI5 V1.2 touch screen
                                         │
                                         ├─ 8 x TMC2209 drivers (UART) ─► X1, X2, Y, Z, Z1, Z2, E0, E1
                                         ├─ Heaters: bed, hot end T0, hot end T1
                                         ├─ Thermistors: bed, T0, T1, chamber
                                         ├─ Fans: part fan T0/T1, hot end fan T0/T1, chamber fan
                                         ├─ Inputs: X1/X2/Y endstops, Z probe, filament sensors T0/T1
                                         └─ Outputs: power relay (Power_OFF), case light
```

- Controller: **BIGTREETECH Manta M8P V1.1** (STM32H723), MCU firmware Klipper v0.13.0-148. Flash config: Formbot's `.9__Formbot__MCU_Flash/MCU_config/BTT_Manta_M8P_V1.1/.config`.
- Host: **BTT CB1** on the M8P. No real-time clock: log timestamps are wrong until it gets network time after boot.
- The printer can switch its own power off (`Power_OFF` macro, output pin PC3). The `end_print_off` end G-code uses it, which is why the web interface goes offline after a print. That is normal.

## 2. Motion

All drivers are TMC2209 in UART mode.

| Axis | Klipper section | Step | Dir | Enable | UART | Endstop | Microsteps | rotation_distance | Run current |
|------|-----------------|------|-----|--------|------|---------|-----------|-------------------|-------------|
| X1 (T0 carriage) | `stepper_x` | PE2 | !PB4 | !PC11 | PC10 | ~PF3 (min, X0) | 128 | 31.96 | 0.90 A |
| X2 (T1 carriage) | `dual_carriage` | PF12 | !PF11 | !PB3 | PF13 | ~PF4 (max, X433) | 128 | 31.96 | 0.90 A |
| Y | `stepper_y` | PD7 | !PD6 | !PF10 | PF9 | ~PF5 (max, Y307 back) | 128 | 39.92 | 1.5 A |
| Z left | `stepper_z` | PD3 | !PD2 | !PD5 | PD4 | probe (virtual endstop) | 128 | 4 (ball screw) | 0.8 A |
| Z back | `stepper_z1` | PC9 | !PC8 | !PD1 | PD0 | – | 128 | 4 | 0.8 A |
| Z right | `stepper_z2` | PA10 | !PA14 | !PA15 | PF8 | – | 128 | 4 | 0.8 A |
| Extruder T0 | `extruder` | PD11 | PD9 | !PD15 | PD14 | – | 16 | 4.637 (Orbiter 2.0) | 0.7 A |
| Extruder T1 | `extruder1` | PD8 | PC6 | !PC7 | PD10 | – | 16 | 4.637 | 0.7 A |

Travel: X 0..359 (T0), dual carriage 75..434, Y 0..308, Z −5..290. Z-tilt motor positions (−32.2, −3.25), (216, 383.45), (472.8, −3.25).

Z ball screws back-drive when the motors are unpowered, so the bed drifts slightly out of tram at every power-up. `start_print` runs `Z_TILT_ADJUST` every print to correct it. **Never push the bed by hand.**

## 3. Heaters and temperature sensors

| Function | Klipper section | Heater pin | Sensor pin | Sensor type | Max temp |
|----------|-----------------|-----------|-----------|-------------|---------|
| Hot end T0 | `extruder` | PE3 | PA1 | ATC Semitec 104NT-4-R025H42G **(changed from EPCOS 100K)** | 330 °C |
| Hot end T1 | `extruder1` | PB5 | PA2 | ATC Semitec 104NT-4-R025H42G **(changed)** | 330 °C |
| Bed | `heater_bed` | PE1 | PA0 | EPCOS 100K B57560G104F | 125 °C |
| Chamber (sensor for chamber fan) | `temperature_fan chamber_fan` | – | PA3 | EPCOS 100K B57560G104F | 65 °C |
| Mainboard MCU | `temperature_sensor Mainboard` | – | internal | temperature_mcu | – |
| CB1 host | `temperature_sensor Host` | – | internal | temperature_host | – |

All heaters have `verify_heater` enabled (Klipper shuts down if a heater can't reach or hold temperature).

**Thermistor note.** The Trianglelab TD6S CHC ceramic heater core has a built-in 104NT-4 thermistor. With Formbot's EPCOS curve the hot end read wrong (idle reading didn't match room temperature). If you fit TD6S or other CHC-style cores, change `sensor_type` as in [`config/printer_overrides.cfg`](../config/printer_overrides.cfg), then re-run PID.

> Formbot's optional mainboard-fan mod (`2__Formbot_MODs/23__MB_Fan`) moves the bed heater to **PB7** and the chamber fan to **PE1**, and uses PE4 for a mainboard fan. This printer does **not** have that mod. Check which layout your printer has before changing pins.

## 4. Fans

| Fan | Klipper section | Pin | Control |
|-----|-----------------|-----|---------|
| Part cooling T0 | `fan_generic Tool_0_partfan` | PE6 | Slicer (M106 via Formbot macros) |
| Part cooling T1 | `fan_generic Tool_1_partfan` | PC12 | Slicer |
| Hot end (heatsink) T0 | `heater_fan hotend_T0_fan` | PE0 | Automatic when T0 is hot |
| Hot end (heatsink) T1 | `heater_fan hotend_T1_fan` | PE5 | Automatic when T1 is hot |
| Chamber fan | `temperature_fan chamber_fan` | PE4 | Watermark on chamber thermistor (PA3), max 65 °C |

There is no plain `[fan]` section; Formbot's macros map M106/M107 to the active tool's part fan.

## 5. Inputs: probe, endstops, filament sensors

| Input | Klipper section | Pin | Notes |
|-------|-----------------|-----|-------|
| Z probe (inductive, on T0) | `probe` | PC0 | Offset x 0, y −18.5. Z homes at nozzle X216 Y149 via `homing_override` |
| X1 endstop | `stepper_x` | PF3 (pull-up) | Also TMC diag pin |
| X2 endstop | `dual_carriage` | PF4 (pull-up) | Also TMC diag pin |
| Y endstop | `stepper_y` | PF5 (pull-up) | Back of the machine |
| Filament sensor T0 (runout) | `gcode_button filament_t0_sense` | !PC2 | **Unreliable on this printer:** reads "released" with filament loaded. Being checked |
| Filament unload button T0 | `gcode_button filament_unload_t0` | !PC1 | |
| Filament sensor T1 | `gcode_button filament_t1_sense` | !PC5 | |
| Filament unload button T1 | `gcode_button filament_unload_t1` | !PB0 | |

Formbot also ships a "Smart Sensor" variant (`M1.1_SmartSensor_T0/T1.cfg`, `filament_switch_sensor` on PC2 / PC5 without the `!`). Use the include that matches the sensor fitted.

## 6. Outputs

| Output | Klipper section | Pin | Macros |
|--------|-----------------|-----|--------|
| Printer power latch | `output_pin Power` | PC3 | `Power_ON`, `Power_OFF` (used by `end_print_off`) |
| Case light | `output_pin caselight` | PB6 | `CASELIGHT_ON`, `CASELIGHT_OFF` |

## 7. Display

**BTT HDMI5 V1.2**, 5 in. 800 x 480 capacitive touch. HDMI for video and USB for touch, both from the CB1. Replaced Formbot's SPI TFT35. To switch from the SPI screen to HDMI on the CB1, edit `/boot/BoardEnv.txt`: comment out the SPI screen lines, enable the HDMI line, reboot. Case: [mods/hdmi5-v1.2-screen-case](../mods/hdmi5-v1.2-screen-case/).

## 8. Hot end wiring

Both heads use **Trianglelab TD6S 24 V, model A** hot ends (replaced the stock hot ends after the T0 heater failed open in Nov 2025).

| Lead | Goes to | Board pins (T0 / T1) |
|------|---------|----------------------|
| Heater, 24 V, 2 wires (not polarised) | Heater output | PE3 / PB5 |
| Thermistor 104NT-4, 2 wires (not polarised) | Thermistor input | PA1 / PA2 |

Connectors: Formbot's factory connectors on the head harness were kept; the matching mating ends were crimped onto the TD6S heater and thermistor leads, so no harness changes were needed. Connector type to be confirmed from a photo (see [PARTS_LIST.md](PARTS_LIST.md#hot-ends-and-wiring)).

Rules for heater connections:
- Heater current at 24 V is a few amps continuous. Use a connector rated for it and crimp with the correct die; no solder-tinned ends in screw terminals.
- Strain-relieve the leads on the carriage so the moving cable chain doesn't flex the crimp.
- After any hot end work: check the thermistor reads room temperature cold, run `PID_CALIBRATE`, and redo the probe Z offset.

## 9. Network and software

- Klipper (dev channel), Moonraker, Mainsail, KlipperScreen on the CB1; Formbot's config arrives through the Mainsail Update Manager (`Marathon` component).
- Printer config changes are made in Mainsail (Machine tab) or uploaded through Moonraker, then `RESTART`.
- On this printer a `SAVE_CONFIG` once dropped the CB1 off Wi-Fi and needed a hard power cycle. A plain `RESTART` has always been clean. If the CB1 drops off the network after a save, power-cycle it.
- Shut down with the `Power_OFF` macro or the Mainsail power menu where possible. Hard power-offs count against Moonraker's "unsafe shutdown" counter and risk SD card corruption.
