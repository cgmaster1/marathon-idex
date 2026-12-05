# BTT HDMI5 V1.2 screen case for the Formbot Marathon (v9)

A remix of the Formbot Marathon HDMI5 display case that fits the **BIGTREETECH HDMI5 V1.2** touch screen. The original case was made for the HDMI5 V1.1. The V1.2 has its plugs in different places, and its flex cables catch on the original case.

The original design is **Formbot's "Mod BTT HDMI 5"** (version 2024-06-07, designed by Dr. Ing. Dan Andrei Marinescu). This remix changes only the display case (Case A). The original cover (Case B) is used as it is.

![Section across the flex cable edge](v9_flex_relief_section.png)

## What's different from the Formbot original

| # | Change | Why |
|---|--------|-----|
| 1 | Left side cable slot filled | The V1.2 has no connectors on that side. |
| 2 | Pocket behind the board's top right corner, plus a channel to a new window in the centre of the mounting face, with a closed hood on the back | The V1.2's right-angle HDMI/USB plugs stick out about 30 mm behind the board. The cables run inside the case and go into the printer frame through the centre window, so none show. |
| 3 | Zip tie anchor removed and its slots closed | The cables are routed inside, so it isn't needed. |
| 4 | Counterbores for the 2 frame-mounting screws | The screw heads sit flush inside the case. |
| 5 | 1.2 mm relief in the inner wall along the bottom edge of the screen | The two gold LCD/touch flex cables wrap around that edge of the panel and were pinched. This gives about 1 mm of clearance. |
| 6 | Pin-hole closed at the end of the old left-side slot | Fixes a small slit left by change 1 in earlier versions. |

## Parts list

| Qty | Part | Notes |
|-----|------|-------|
| 1 | BIGTREETECH HDMI5 V1.2, 5 in. IPS touch screen, 800 x 480, capacitive touch | Comes with its HDMI and USB cables |
| 1 | Printed display case: `HDMI5_V1.2_Case_A_v9.stl` | This remix |
| 1 | Printed display cover (Formbot original Case B) | Unchanged from Formbot's files |
| 4 | M3 brass heat-set inserts | In the case, for the cover screws |
| 4 | M3 x 10 socket head cap screws (DIN 912) | Cover to case |
| 2 | M3 x 8 socket head cap screws (DIN 912) | Case to printer frame, from inside the case (counterbored) |
| 1 | Short HDMI cable, or a flat/thin HDMI cable with the right ends for your board | The cable supplied with the screen is long and thick. Formbot's guide recommends a thinner one. |
| 1 | USB cable for touch | Screen to printer board |

## Printing

Settings used for the prototype on a Formbot Marathon (PLA, 0.4 mm nozzle):

- Layer height 0.2 mm, first layer 0.3 mm
- 2 perimeters, 4 top and 4 bottom layers
- 15 % gyroid infill
- Mounting face down on the bed
- Supports on, organic, 30° threshold (for the hood on the back and the centre window)
- 5 mm brim
- Nozzle 200 °C, bed 60 °C
- About 9.5 h and 122 g of PLA
- Part volume 130 cm³ (161 g if it were printed 100 % solid)

## Assembly

1. Remove the stock SPI screen.
2. Press the 4 M3 heat-set inserts into the case.
3. Fasten the case to the printer frame with 2 M3 x 8 screws from inside the case.
4. Plug the HDMI and USB cables into the screen. Run them through the channel and out the centre window into the frame.
5. Set the screen in the case. Check that the flex cables along the bottom edge sit in the relief and aren't pinched.
6. Fasten the cover with 4 M3 x 10 screws.
7. Switch the printer from the SPI screen to HDMI. On BTT CB1/Manta boards, edit `/boot/BoardEnv.txt`: comment out the SPI screen lines, uncomment the HDMI line, then reboot.

## Files

| File | What it is |
|------|-----------|
| `HDMI5_V1.2_Case_A_v9.stl` | Ready to slice |
| `HDMI5_V1.2_Case_A_v9.step` | Model for CAD (mm). It was converted from a mesh, so the round areas are faceted. SolidWorks 2026 imports it as surfaces, not a solid, so mass shows 0. |
| `HDMI5_V1.2_case_v9.scad` | Parametric OpenSCAD source. It needs Formbot's original Case A STL in the same folder (from Formbot's `2__Formbot_MODs/22__BTT_HDMI5` mod files). |
| `v9_flex_relief_section.png` | Section view of the flex cable relief |

## Credits and licence

- Original case and cover: Formbot / Vivedino, "Mod BTT HDMI 5" by Dr. Ing. Dan Andrei Marinescu.
- BTT HDMI5 hardware files: https://github.com/bigtreetech/BIGTREETECH-TouchScreenHardware/tree/master/BTT%20HDMI5
- Remix: John Hughes, Hughes Services

**Licence:** GPL-3.0, the same as Formbot's original files ([FORMBOT/Marathon_UpdateManager](https://github.com/FORMBOT/Marathon_UpdateManager)). See the [LICENSE](../../LICENSE) at the top of this repository.
