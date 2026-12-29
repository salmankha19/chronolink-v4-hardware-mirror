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
| `stl/front_bezel.stl` | Front shell: display window, lens pocket, 12 x 5 mm rounded USB-C port on the bottom edge (straddles the seam), 4 screw bosses. |
| `stl/back_tub.stl` | Rear shell: speaker pocket (bottom wall, 2 x 2 side walls split by 12 mm wire slots, two retainer lips at the open end), 20-hole cone grille, battery bay (1 mm recess + 2 x Ø3.5 zip-tie holes), vent slots, LED cutout, 4 screw bosses. |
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
| `USB_X` | `35` | USB-C connector X position. `usb()` cuts a **12 x 5 mm rounded (r 2.0) slot** at `Z 10.5 … 15.5` through **both** rims, so the connector sits in the seam. |
| `BTN_Y` | `[-10, 10]` (`BTN_X = 52`, `BTN_D = 2.5`) | Tactile-button Y offsets and Ø (front bezel holes). |
| Mounting-hole pattern | `HOLE_DX = 104.21`, `HOLE_DY = 53.04` | Measure the 4 PCB hole centres; they must be 4 mm from each edge. |

`SPK_POS` / `SPK` (speaker pocket), `SPK_ZH` (pocket wall height) and `SPK_LIP`
(height of the two open-end retainer lips) are worth a quick caliper check too, as
are `PCB_W` / `PCB_H`.

`BTN_EN=false`: the front button pinholes are disabled, because the BOOT/RESET buttons
face the rear — service the board via USB auto-reset or by opening the case. The
`BTN_*` parameters stay in the model, so setting the flag to `true` brings the
pinholes back. `BATT_EN=true` enables the battery bay (see below).

## Case features (final v3)

* **USB-C port = 12 x 5 mm rounded opening on the bottom edge (not an SD slot).**
  `usb()` is `rrect(12, 5, 2.0, -4, 4)` rotated into the bottom long wall at
  `x = USB_X = 35`, centred on `Z 13` (so `Z 10.5 … 15.5`, 2 mm corner radii) and
  extruded ±4 mm about the seam plane `y = -OH/2`. It is cut through the front rim
  **and** its tongue (`usb()` sits in the *outer* `difference()` of `front()`), and
  through the matching back rim, so the connector is not pinched by either half when
  the case closes. There is **no 22 mm rectangle** anywhere — the old 22 x 8 mm notch
  and its `USB_W` / `USB_Z` parameters are gone.
* **No microSD cutout.** The microSD slot is unused on this build, so it is gone from
  the model entirely — the `sd()` module, its calls (`front()` and `back()`) and the
  `SD_Y` / `SD_W` / `SD_Z` / `SD_EN` parameters were deleted. Both shells are solid
  on the short (`±x`) walls and the rim there is uninterrupted.
* **Speaker pocket (rear shell, rel `SPK_POS`), cone-down.** The speaker sits on the
  floor with its **cone facing the floor** (`Z 15.6 … 24.6`, i.e. `BIZ-SPK_ZH …
  BIZ`). Pocket walls are 2.5 mm thick: a bottom wall plus two side walls per side,
  each side wall split by a **12 mm wire slot centred on the speaker**. The **two
  retainer lips sit at the open (back) end** of the pocket — `42 x 4.5`, `Z 15.6 …
  17.6`, i.e. `BIZ-SPK_ZH … BIZ-SPK_ZH+SPK_LIP` — one on each long side (`y = ±12.25`
  rel, both overhanging **inward**), and **catch the speaker's back face**. They are
  part of the pocket walls, **not fused to the floor**: the floor-end band
  (`Z 22.6 … 24.6`, `BIZ-SPK_LIP … BIZ`) is completely clear. Their inner edges are
  20.0 mm apart against the 28.1 mm speaker, so each lip overhangs the speaker rim by
  ~4 mm per side. Fit it by **tilting and snapping** it under the lips: drop the
  speaker in cone-down, then press it in so the lips snap over its back face. Tape
  the rim to the floor as well. The speaker lead exits through **either 12 mm side
  slot**.
* **Grille in front of the cone.** 20 x Ø3 mm holes (`gx = -16…16` step 8,
  `gy = -10, -3, 3, 10`) through the 2.4 mm floor, directly in front of the cone —
  not over the tape-sealed rim.
* **Battery bay — enabled (`BATT_EN=true`).** A `30 x 20 x 1 mm` recess in the floor
  at `+38, -14` (cut 1 mm into the floor from the inner face at `BIZ`) plus **two
  Ø3.5 mm round zip-tie holes** through the floor at `x = +30` and `x = +46`
  (`y = -14`). There are **no vertical strap slots**: the cell is held by its own
  tape plus a zip tie threaded through the two round holes.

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
| `front_bezel` | 16.11 |
| `back_tub` | 28.79 |
| `led_window_module` | 0.98 |
| `desk_stand` | 71.12 |
| `fit_test_coupon` | 1.99 |
| `hole_pattern_gauge` | 3.14 |

If every file comes out at the same size (and the identical volume) the `-D part=`
override did not take effect and the assembly preview was exported instead of the
individual parts.

## Assembly

Hardware: 4x M3x20 socket/pan head screws TOTAL — one per corner. Each screw
retains the back cover and captures the PCB; there is no separate PCB screw set.

1. Seat the module: lay the ES3C40P into the front bezel so the touch lens sits
   in the 1.9 mm pocket; align the 4 PCB holes over the front bosses.
2. Speaker: cone **down**. The **retainer lips at the open end catch the speaker's back
   face (tilt/snap under); they are not floor-fused** — drop the speaker into the pocket
   (bottom wall + two side walls) cone-down, then press it in until the lips snap over
   its back face. Press its tape to the floor too and take the lead out through
   **either** of the 12 mm side wire slots nearest the 1.25 mm jack. The 20-hole grille
   is in the floor directly in front of the cone. Battery: tape + zip tie — lay the cell
   in the 30 x 20 mm bay at `+38, -14` (1 mm recess in the floor) and thread the zip tie
   through the **two Ø3.5 round holes** at `x = +30` and `x = +46` (no vertical slots).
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
