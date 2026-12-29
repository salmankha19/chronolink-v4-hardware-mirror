# ES3C40P Desk Clock Case

Parametric OpenSCAD enclosure for the **ES3C40P 4.0" landscape display** on the
ChronoLink / WifiClock v4 mainboard (PCB 112.21 x 61.04 mm, 1.6 mm thick).
Two-piece shell held together by 4 screws through the PCB, a snap-in LED window
module, and a wedge desk stand.

## Files

| File | Purpose |
|------|---------|
| `es3c40p_case.scad` | Parametric model. `part` selects the piece: `front`, `back`, `led`, `stand`, `coupon` (or anything else = assembly preview with PCB block). |
| `render_stl.ps1` | Batch-exports all 5 STLs into `stl/` with OpenSCAD 2021.01 (binary STL). |
| `stl/front_bezel.stl` | Front shell: display window, lens pocket, USB / SD / button cutouts, 4 screw bosses. |
| `stl/back_tub.stl` | Rear shell: speaker pocket + grille, vent slots, LED cutout, 4 screw bosses. |
| `stl/led_window_module.stl` | 12 mm status-LED window plate with light tunnel; snaps into the back shell. |
| `stl/desk_stand.stl` | Wedge stand, 15 deg viewing angle. |
| `stl/fit_test_coupon.stl` | Small coupon that reproduces the lens pocket depth, boss pilot, screw clearance and counterbore. |
| `stl/hole_pattern_gauge.stl` | 4-pin hole-pattern gauge: PCB outline plate with Ø3.1 x 4 pins at the mounting-hole centres (`HOLE_DX` x `HOLE_DY`). |

## Hardware

* **4x M3x20 screws** — inserted from the back: they pass through the **back bosses**,
  through the **PCB mounting holes**, and thread into the **front bosses**
  (self-tapping into the Ø2.6 mm pilots; Ø3.4 mm clearance in the back bosses with
  Ø6.2 x 3 mm counterbores so the screw heads sit flush).
* Boss pattern: `HOLE_DX = 104.21`, `HOLE_DY = 53.04` (i.e. 4 mm in from each PCB edge).
* Nothing else is needed: the PCB is clamped between the two shells, the LED module
  slides into the back shell, and the stand is a friction fit.

## Print settings

* **0.2 mm layers, 3 perimeters, 15% grid infill, no supports** (all parts are
  designed to print without them).
* **Front + LED module: white PLA.**
* **Back + stand: gray PLA.**
* **Print `fit_test_coupon` AND `hole_pattern_gauge` first.** The PCB must drop
  onto all 4 gauge pins and its outline must match the gauge plate. If a pin
  misses, do not guess — measure the actual hole centre-to-centre spans and
  report. Test-fit the coupon against the real display module and an M3 screw
  before committing to the ~4 h full print.

## VERIFY before the full print

Measure against the real parts and update these parameters in `es3c40p_case.scad`:

| Parameter | Current value | Check |
|-----------|---------------|-------|
| `MODULE_T` | `11.45` | Lens front to PCB back face, worst case. If the coupon shows a gap, set `6.0` and re-check the stack-up. |
| `LED_POS` | `[13.9, -4.5]` | Status-LED position on the PCB vs. the back-shell cutout. |
| `USB_X` | `35` (`USB_W = 22`, `USB_Z = [8.5, 17.5]`) | USB-C connector X position and height off the PCB. |
| `SD_Y` | `0` (`SD_W = 16`, `SD_Z = [9, 15]`) | microSD slot Y position and height. |
| `BTN_Y` | `[-10, 10]` (`BTN_X = 52`, `BTN_D = 2.5`) | Tactile-button Y offsets and Ø (front bezel holes). |
| Mounting-hole pattern | `HOLE_DX = 104.21`, `HOLE_DY = 53.04` | Measure the 4 PCB hole centres; they must be 4 mm from each edge. |

`SPK_POS` / `SPK` (speaker pocket) and `PCB_W` / `PCB_H` are worth a quick caliper
check too.

`SD_EN=false` and `BTN_EN=false`: the microSD cutout and the front button pinholes are
disabled — the MicroSD is unused on this build, and the BOOT/RESET buttons face the
rear. Service the board via USB auto-reset or by opening the case. The `SD_*` and
`BTN_*` parameters stay in the model, so setting either flag to `true` brings the
cutout back.

## Rendering the STLs

Run from this folder (Windows PowerShell 5.1):

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\render_stl.ps1
```

The script wipes `stl\*.stl`, renders the 6 parts with `--export-format binstl`
(OpenSCAD 2021.01 defaults to ASCII STL) and aborts if any render fails.
`render_stl.ps1` requires Windows PowerShell 5.1 (the -D quoting workaround is
5.1-specific; PS 7.3+ needs a different passing mode).

Expected mesh volumes (sanity check after rendering, +/-2%):

| Part | Volume (cm3) |
|------|--------------|
| `front_bezel` | 15.91 |
| `back_tub` | 26.99 |
| `led_window_module` | 0.98 |
| `desk_stand` | 71.12 |
| `fit_test_coupon` | 1.99 |
| `hole_pattern_gauge` | 3.14 |

If every file comes out at ~526,684 bytes / 54.4 cm3, the `-D part=` override did
not take effect and the assembly preview was exported instead of the individual
parts.

## Assembly

Hardware: 4x M3x20 socket/pan head screws TOTAL — one per corner. Each screw
retains the back cover and captures the PCB; there is no separate PCB screw set.

1. Seat the module: lay the ES3C40P into the front bezel so the touch lens sits
   in the 1.9 mm pocket; align the 4 PCB holes over the front bosses.
2. Speaker: drop into the retention ring (locates + anti-shift), press its tape to the
   floor (primary retention), route wire along bottom wall, plug the 1.25 mm jack.
   The 3 grille slots sit above the speaker because the tape seals its footprint.
3. LED window module: power the board via USB, slide the module into its 12.2 mm
   hole, position over the brightest spot, dab glue on the flange.
4. Close: lay the back tub on (tongue-and-groove self-aligns; back bosses stop
   0.2 mm above the PCB back). Drive the 4x M3x20 from the BACK: counterbore ->
   back boss Ø3.4 clearance -> PCB hole Ø3.2 -> front boss Ø2.6 pilot.
   Hand-tight + 1/4 turn; do not overtighten (self-tapping PLA).

## Thermal note

The charge IC reaches **62 °C** and PLA softens at about **55 °C**:

* Keep the bottom intake slots and the top exhaust slots unblocked.
* Check the case temperature during the first charge cycle.
* If the back runs hot, print the back tub in **PETG** instead of PLA.
